/* Browser checks use both a project-subpath HTTP mount and the offline file tree. */
const assert=require("node:assert/strict");
const fs=require("node:fs"),http=require("node:http"),path=require("node:path");
const {pathToFileURL}=require("node:url");
const args=Object.fromEntries(process.argv.slice(2).reduce((list,arg,i,all)=>i%2?list:[...list,[arg,all[i+1]]],[]));
const repo=path.resolve(__dirname,".."),root=path.resolve(args["--site"]||repo);
const playwright=require(require.resolve("playwright",{paths:args["--modules"]?[path.dirname(path.resolve(args["--modules"]))]:[repo]}));
const mime={".html":"text/html;charset=utf-8",".js":"text/javascript;charset=utf-8",".css":"text/css",".pdf":"application/pdf",".json":"application/json",".woff2":"font/woff2",".woff":"font/woff",".md":"text/plain;charset=utf-8",".tex":"text/plain;charset=utf-8"};
async function main(){
 const server=http.createServer((req,res)=>{
   const url=new URL(req.url,"http://localhost");
   if(!url.pathname.startsWith("/research/")){res.writeHead(404);return res.end();}
   const relative=decodeURIComponent(url.pathname.slice(10))||"index.html",file=path.resolve(root,relative);
   if(!file.startsWith(root+path.sep)||!fs.existsSync(file)||!fs.statSync(file).isFile()){res.writeHead(404);return res.end();}
   const size=fs.statSync(file).size;res.writeHead(200,{"Content-Type":mime[path.extname(file)]||"application/octet-stream","Content-Length":size});
   fs.createReadStream(file).on("error",()=>res.destroy()).pipe(res);
 });
 await new Promise(resolve=>server.listen(0,"127.0.0.1",resolve));
 const browser=await playwright.chromium.launch(args["--chrome"]?{executablePath:path.resolve(args["--chrome"]),headless:true}:{channel:"chrome",headless:true});
 try{
  const addr="http://127.0.0.1:"+server.address().port+"/research/";
  for(const [mode,url] of [["http",addr],["file",pathToFileURL(path.join(root,"index.html")).href]]){
   const ctx=await browser.newContext({viewport:{width:1360,height:900},reducedMotion:"reduce"});
   const page=await ctx.newPage(),errors=[],external=[];
   page.on("pageerror",err=>errors.push(err.message));
   page.on("request",req=>{const u=req.url();if(/^https?:/.test(u)&&!u.startsWith(addr)&&!u.startsWith("http://127.0.0.1:"))external.push(u);});
   await page.goto(url,{waitUntil:"load"});await page.locator(".paper").first().waitFor();
   assert.equal(await page.locator(".paper").count(),4);assert.equal(await page.locator(".paper .katex").count(),4);
   const catalogue=JSON.parse(fs.readFileSync(path.join(root,"data/claim-index.json"),"utf8")).concat(JSON.parse(fs.readFileSync(path.join(root,"data/review-additions.json"),"utf8")),JSON.parse(fs.readFileSync(path.join(root,"data/whole-line.json"),"utf8")));
   assert.equal(await page.locator("#graph-select option").count(),catalogue.length);
   if(mode==="http"&&args["--shots"]){fs.mkdirSync(args["--shots"],{recursive:true});await page.screenshot({path:path.join(args["--shots"],"desktop.png")});}
   await page.locator("#filter").selectOption("candidate");assert.match(await page.locator("#result-count").innerText(),/^20 /);
   await page.locator("#filter").selectOption("all");await page.locator("#search").fill("第 56 阶段");
   assert.equal(parseInt(await page.locator("#result-count").innerText(),10),catalogue.filter(r=>r.stage===56).length);
   assert.equal(await page.locator("#note-read").getAttribute("href"),"proofs/whole-line.zh.html");
   for(const stage of [67,68]){
     await page.locator("#search").fill("第 "+stage+" 期");
     assert.equal(await page.locator(".result-row").count(),catalogue.filter(r=>r.stage===stage).length);
   }
   await page.locator("#graph-select").selectOption("S68-P1");
   assert.match(await page.locator("#graph").innerText(),/S67-PH/);
   await page.locator("#search").fill("S35-DIMENSION");await page.locator(".result-row summary").first().click();
   await page.locator(".result-row[open] button").click();assert.equal(await page.locator("#graph-select").inputValue(),"S35-DIMENSION");
   await page.locator("#graph-select").selectOption("R56-7900");assert.match(await page.locator("#graph").innerText(),/R56-8400/);
   await page.locator("#graph .gnode").first().click();assert.equal(await page.locator("#graph-select").inputValue(),"R56-8400");
   await page.locator("#history-type").selectOption("α");assert.match(await page.locator("#history-rows").innerText(),/7,900/);
   const stats=await page.locator("#sim-stat").innerText();await page.locator("#next-seed").click();assert.equal(await page.locator("#seed").inputValue(),"2027");
   await page.locator("#seed").fill("2026");assert.equal(await page.locator("#sim-stat").innerText(),stats);
   await page.locator("#intensity").fill("4");await page.locator("#depth").fill("12");await page.locator("#seed").fill("0");assert.match(await page.locator("#sim-note").innerText(),/16/);
   await page.locator("#theme").click();assert.equal(await page.locator("html").getAttribute("data-theme"),"dark");
   await page.locator("#lang").click();assert.equal(await page.locator("html").getAttribute("lang"),"en");assert.match(await page.locator("h1").innerText(),/Discrete probability/);
   assert.equal(await page.locator("#note-read").getAttribute("href"),"proofs/whole-line.html");
   for(const stem of ["whole-line","whole-line.zh"]){
     const note=await ctx.newPage();
     await note.setViewportSize({width:390,height:844});
     await note.goto(new URL("proofs/"+stem+".html",page.url()).href);
     assert(await note.locator("article math").count()>=65);
     assert.equal(await note.locator(".katex-error").count(),0);
     assert(await note.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),"Note overflow");
     await note.close();
   }
   await page.locator(".paper button").first().click();assert(await page.locator("#reader").isVisible());assert.match(await page.locator("#reader-frame").getAttribute("src"),/paper\.pdf$/);await page.locator("#close-reader").click();
   if(mode==="http"){
     for(const p of await page.evaluate(()=>window.RELEASE_DATA.papers)){
       for(const file of ["paper.pdf","zh.pdf","zh.html","sources.json","main.tex"]){
         const response=await ctx.request.get(addr+"papers/"+p.slug+"/"+file);assert.equal(response.status(),200,file);
         if(file.endsWith(".pdf"))assert.equal((await response.body()).subarray(0,5).toString(),"%PDF-");
       }
     }
   }
   await page.setViewportSize({width:390,height:844});await page.locator("#lang").click();await page.evaluate(()=>scrollTo(0,0));
   assert(await page.evaluate(()=>document.documentElement.scrollWidth<=innerWidth+1),"Mobile overflow");
   if(mode==="http"&&args["--shots"])await page.screenshot({path:path.join(args["--shots"],"mobile-dark.png")});
   assert.deepEqual(errors,[]);assert.deepEqual(external,[]);await ctx.close();
   console.log(mode+": bilingual navigation, PDFs, stage filters, graph, constants, simulator, themes and mobile layout passed");
  }
 }finally{await browser.close();await new Promise(resolve=>server.close(resolve));}
}
main().catch(e=>{console.error(e);process.exitCode=1;});
