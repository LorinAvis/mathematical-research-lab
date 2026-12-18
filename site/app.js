(function () {
"use strict";
const data=window.RELEASE_DATA, model=window.SubsumExperiment, $=id=>document.getElementById(id);
function pref(k, fallback){try{return localStorage.getItem(k)||fallback;}catch{return fallback;}}
function save(k,v){try{localStorage.setItem(k,v);}catch{}}
let lang=pref("dpa-language","zh"), theme=pref("dpa-theme","light"), limit=6;
const en=()=>lang==="en", t=(a,b)=>en()?a:b, pair=a=>a[en()?0:1];
const E=(name,klass,value)=>{const v=document.createElement(name);if(klass)v.className=klass;if(value!==undefined)v.textContent=value;return v;};
function link(label,href){const a=E("a","",label);a.href=href;return a;}
function button(label,klass,callback){const b=E("button",klass,label);b.type="button";b.addEventListener("click",callback);return b;}
function selectOptions(el, options, value){el.replaceChildren();for(const [v,label] of options)el.add(new Option(label,v));el.value=value;}
function math(el,tex){el.textContent=tex;if(window.katex)katex.render(tex,el,{throwOnError:true,output:"htmlAndMathml",trust:false});}
const records=new Map(data.claims.map(r=>[r.id,r]));
const candidates=new Map(data.candidates.map(r=>[r.id,r]));
const topicNames={"whole-line":["Whole-line research path","整线研究选录"],"formal":["Formal lemma","形式化引理"],"prob-frequency":["Window frequency","随机窗频率"],"prob-hit":["Hitting probability","命中概率"],"prob-energy":["Random energy","随机能量"],"spectrum":["Spectral measure","谱测度"],"prob-fourier":["Fourier analysis","傅里叶分析"],"correlation":["Arithmetic correlations","算术相关"],"quotient":["Quotient estimates","商区间估计"],"finite":["Finite estimates","有限估计"],"research":["Research problem","研究问题"]};
const coreNames={"S56-POINT":"A pointwise exponent for actual windows","S56-COND-TAIL":"Conditional threshold crossings","S56-INV-COUPLE":"Coupling of inverse window powers","S56-EXT55-ENDPOINT":"Critical absolute-mean endpoint","S55-FREQUENCY":"An improved pointwise window bound","S55-LAW-SCALE":"Joint laws of prime valuations","S56-ARITH-GATE":"Signed phase with two actual counting gates","S56-ARITH-SPLIT":"Two draws and the same-draw residual","S55-ENERGY":"Poisson collision and energy moments","S55-WINDOW-MOMENT":"Inverse moments of the normalized window","S55-RELATIVE":"Relative loss at the random cut","S54-WINDOW":"Coupling at a critical stopping cut"};
function name(r){return en()?r.en||candidates.get(r.id)?.en||coreNames[r.id]||r.title:r.title;}
function topic(r){return topicNames[r.topic]?pair(topicNames[r.topic]):r.topic;}
function kind(r){if(r.type==="research_note")return t("Selected input","研究选录");if(r.type==="review_supplement")return t("Review supplement","外审补证");if(r.status==="REJECTED"||r.tags.includes("rejected"))return t("Rejected in archive","归档否决");if(r.type==="research_target"||r.tags.includes("open"))return t("Open / target","开放问题或目标");if(r.candidate)return t("Registered candidate","登记候选");if(r.type==="formal_lemma")return t("Formal lemma","形式引理");if(r.tags.includes("conditional"))return t("Conditional","条件命题");if(r.tags.includes("known"))return t("Known / standard","已知数学");return t("Archive record","归档条目");}
function paperCards(){
 const host=$("paper-grid");host.replaceChildren();
 for(const p of data.papers){
  const a=E("article","paper"),top=E("div","paper-top");
  top.append(E("span","",pair(p.field)),E("span","",t("Stages ","阶段 ")+p.stages));
  const title=en()?p.en:p.zh, form=E("div","formula");math(form,p.formula);
  const links=E("div","paper-links");const path="papers/"+p.slug+"/";
  const useReader=(file,label)=>{const d=$("reader");$("reader-title").textContent=title+" · "+label;$("reader-open").href=path+file;$("reader-open").textContent=t("Open PDF ↗","单独打开 PDF ↗");$("reader-frame").src=path+file;if(d.showModal)d.showModal();else window.open(path+file,"_blank","noopener");};
  links.append(button(t("Read PDF ↗","阅读英文 PDF ↗"),"text-button",()=>useReader("paper.pdf","EN")),link(t("Chinese edition","中文阅读版"),path+"zh.html"),link("LaTeX",path+"main.tex"),link(t("Evidence","证据"),path+"sources.json"));
  const resources=E("details","paper-resources");resources.append(E("summary","",t("Sources and downloads","源文件与下载")));const downloads=E("div","dl");
  downloads.append(link(t("English PDF","英文 PDF"),path+"paper.pdf"),link(t("Chinese PDF","中文 PDF"),path+"zh.pdf"),...p.texSources.map(f=>link(f,path+f)),link(t("Verify","复验程序"),path+"verify.py"),link(t("Contributions","贡献说明"),path+"credits.md"));resources.append(downloads);
  a.append(top,E("h3","",title),E("p","",pair(p.description)),form,links,resources);host.append(a);
 }
}
function renderResults(){
 const q=$("search").value.trim().toLowerCase(),typed=$("filter").value;
 const stage=q.match(/^(?:stage\s*|第\s*)?([0-9]{1,2})(?:\s*阶段|\s*期)?$/i);
 const sorted=[...data.claims].sort((a,b)=>Number(b.type==="review_supplement")-Number(a.type==="review_supplement")||Number(b.candidate)-Number(a.candidate)||b.stage-a.stage||a.id.localeCompare(b.id));
 const rows=sorted.filter(r=>{
   if(typed==="candidate"&&!r.candidate || typed==="review"&&r.type!=="review_supplement" ||
      typed==="formal"&&r.type!=="formal_lemma" || typed==="open"&&!(r.type==="research_target"||r.tags.includes("open")))return false;
   const queryText=[r.id,r.title,r.statement||"",r.en||"",candidates.get(r.id)?.en||"",coreNames[r.id]||"",r.topic,...(topicNames[r.topic]||[]),r.source,...r.tags].join(" ").toLowerCase();
   return !q || (stage ? +stage[1]===r.stage : queryText.includes(q));
 });
 const host=$("results");host.replaceChildren();$("result-count").textContent=t(rows.length+" matches · archived titles are preserved in their source language",rows.length+" 条匹配 · 展开可查看证据定位和直接依赖");
 for(const r of rows.slice(0,limit)){
   const d=E("details","result-row"),s=E("summary");s.append(E("span","id",r.id),E("span","",name(r)),E("span","tag",kind(r)));d.append(s);
   const detail=E("div","detail");detail.append(E("p","",t("Stage ","阶段 ")+r.stage+" · "+topic(r)));
   if(candidates.has(r.id))detail.append(E("p","",pair(candidates.get(r.id).assessment)));
   if(en()&&name(r)!==r.title)detail.append(E("p","",r.title));
   if(r.statement)detail.append(E("p","",r.statement));
   detail.append(E("p","",t("Source member · ","原证成员 · ")+r.source),E("code","",r.sha256));
   const graphButton=button(t("Inspect proof dependencies →","查看证明依赖 →"),"soft",()=>{$("graph-select").value=r.id;drawGraph();$("dependencies").scrollIntoView();});
   detail.append(E("br"),graphButton);d.append(detail);host.append(d);
 }
 $("more").hidden=limit>=rows.length;$("more").textContent=t("Show more records","显示更多条目");
}
function drawLines(){const host=$("lines");host.replaceChildren();for(const g of data.lines){const a=E("article");a.append(E("h3","",en()?g.en:g.zh),E("p","",pair(g.note)),E("small","id",g.ids.join(" · ")));host.append(a);}}
function drawGraph(){
 const r=records.get($("graph-select").value),host=$("graph");host.replaceChildren();if(!r)return;
 const parents=E("div","graph-stack");
 if(!r.dependencies.length&&!r.other_inputs?.length)parents.append(E("div","micro",t("No direct dependency listed.","原登记未列直接依赖。")));
 for(const id of r.dependencies){const p=records.get(id);const b=button("","gnode",()=>{if(p){$("graph-select").value=id;drawGraph();}});b.append(E("strong","id",id),E("span","",p?name(p):t("External input","外部输入")));if(!p)b.disabled=true;parents.append(b);}
 if(r.other_inputs?.length)parents.append(E("div","micro",t("Outside this selection · ","未选录的直接输入 · ")+r.other_inputs.join(", ")));
 const current=E("div","graph-current");current.append(E("strong","id",r.id),E("p","",name(r)));
 host.append(parents,E("div","arrow","→"),current);
 $("graph-caption").textContent=r.other_inputs?t("Only selected records are navigable. The hashes identify the original local sources.","仅选录条目可继续回溯，哈希值对应本地保存的原始材料。"):t("Select a dependency to trace it further. Each archive record identifies its proof by SHA-256.","点击一项直接依赖可继续回溯。归档条目通过 SHA-256 定位原证明。");
}
const svgNS="http://www.w3.org/2000/svg";
function S(tag, attributes={},content){const el=document.createElementNS(svgNS,tag);for(const [k,v] of Object.entries(attributes))el.setAttribute(k,v);if(content!==undefined)el.textContent=content;return el;}
function drawHero(){const svg=$("hero-plot");svg.replaceChildren();const atoms=model.sample(26,1/Math.LN2,11);
 for(let i=0;i<=4;i++){const x=32+i*108;svg.append(S("line",{x1:x,y1:15,x2:x,y2:181,stroke:"#52766a","stroke-width":.65}),S("text",{x:x,y:201,fill:"#c4d4c2","font-family":"monospace","font-size":10,"text-anchor":"middle"},(i/4).toFixed(2)));}
 for(let row=0;row<6;row++){const y=22+27*row,n=Math.min(2+row,atoms.length),color=row>=4?"#f3b292":"#c3dbbf";svg.append(S("line",{x1:32,x2:464,y1:y,y2:y,stroke:"#476a60","stroke-width":.8}));
  for(const x of model.subsums(atoms.slice(0,n))){svg.append(S("line",{x1:32+432*x,x2:32+432*x,y1:y-4,y2:y+4,stroke:color,"stroke-width":row>2?1.7:2.2}));}
  svg.append(S("text",{x:5,y:y+3,fill:"#c4d4c2","font-family":"monospace","font-size":10},n));
 }}
function drawHistory(){
 const mode=$("history-type").value;const points=data.history.filter(h=>mode==="rate"||(h.symbol===mode&&h.constant!==null));
 const value=h=>mode==="rate"?h.exponent:h.constant,vals=points.map(value),lo=Math.min(...vals),hi=Math.max(...vals);
 const scaleV=v=>mode==="rate"?v:Math.log(v),bottom=scaleV(lo),top=scaleV(hi),sx=i=>46+(i/(points.length-1||1))*460,sy=v=>120-((scaleV(v)-bottom)/(top-bottom||1))*88;
 const svg=S("svg",{viewBox:"0 0 548 156",role:"img","aria-label":t("History of certified upper bounds","历次已证上界")});
 for(let j=0;j<=2;j++)svg.append(S("line",{x1:36,x2:516,y1:32+44*j,y2:32+44*j,stroke:"var(--border)","stroke-dasharray":"3 4"}));
 svg.append(S("polyline",{points:points.map((h,i)=>sx(i)+","+sy(value(h))).join(" "),fill:"none",stroke:"var(--accent)","stroke-width":2.3}));
 for(const [i,h] of points.entries()){const y=sy(value(h));const circle=S("circle",{cx:sx(i),cy:y,r:4,fill:"var(--accent)"});circle.append(S("title",{},h.stage+" · "+value(h)));svg.append(circle,S("text",{x:sx(i),y:143,fill:"var(--muted)","text-anchor":"middle","font-size":11},h.stage));}
 $("history-plot").replaceChildren(svg);
 $("history-title").textContent=mode==="rate"?t("Pointwise exponent","逐点收敛指数"):t("Constant at exponent ","固定指数的常数 ")+mode;
 $("history-note").textContent=mode==="rate"?t("R marks independent review, + a supplement, and RC the publication cross-review. Mean and finite-p exponents concern different norms.","R 表示独立审查，+ 表示后续补遗，RC 表示定稿交叉复核。平均端点和有限阶指数分别对应不同范数。"):t("Logarithmic vertical scale. The table keeps the exponent fixed for each comparison.","纵轴为对数尺度。表中各行采用相同指数。");
 math($("history-formula"),mode==="rate"?String.raw`\alpha=0.439393840897\ldots`:String.raw`|R(v)|\leq C v^{s}`);
 const tr=E("tr");[t("Stage","阶段"),t("Exponent","指数"),"C",t("Source","来源")].forEach(s=>tr.append(E("th","",s)));$("history-head").replaceChildren(tr);
 $("history-rows").replaceChildren(...points.map(h=>{const r=E("tr");[h.stage,h.symbol+" ≈ "+h.exponent.toFixed(5),h.constant===null?t("finite","有限"):h.constant.toLocaleString("en-US"),pair(h.label)].forEach(x=>r.append(E("td","",x)));return r;}));
}
function drawSimulation(){
 const seed=Number($("seed").value),lambda=Number($("intensity").value),depth=Number($("depth").value),rad=Number($("radius").value);
 if(![$("seed"),$("intensity"),$("depth")].every(v=>v.value!==""&&v.validity.valid)){ $("sim-note").textContent=t("Use the displayed parameter ranges.","请在控件给定的范围内填写参数。");return;}
 const atoms=model.sample(seed,lambda,depth),keep=atoms.slice(0,16),sums=model.subsums(keep),merged=model.intervals(sums,rad),coverage=merged.reduce((n,[a,b])=>n+b-a,0);
 const svg=$("sim-plot");svg.replaceChildren();const X=v=>52+538*v;
 for(let i=0;i<=4;i++){const x=X(i/4);svg.append(S("line",{x1:x,x2:x,y1:30,y2:162,stroke:"var(--border)","stroke-dasharray":"3 4"}),S("text",{x,y:183,"text-anchor":"middle","font-size":12,fill:"var(--muted)"},i/4));}
 const labels=[t("atoms","原子"),t("sums","子和"),t("union","并集")];
 for(const [i,y] of [54,99,144].entries())svg.append(S("line",{x1:52,x2:590,y1:y,y2:y,stroke:"var(--rule)"}),S("text",{x:3,y:y+4,fill:"var(--muted)","font-size":12},labels[i]));
 keep.forEach(v=>svg.append(S("circle",{cx:X(v),cy:54,r:3.7,fill:"var(--accent)"})));
 // Pixel binning affects ink only. The union below uses every enumerated sum.
 const pixels=new Set(sums.map(v=>Math.round(538*v)));for(const px of pixels)svg.append(S("line",{x1:52+px,x2:52+px,y1:91,y2:107,stroke:"var(--muted)","stroke-width":1}));
 for(const [l,r] of merged)svg.append(S("rect",{x:X(l),y:139,width:538*(r-l),height:10,fill:"var(--accent)"}));
 const stats=$("sim-stat");stats.replaceChildren();for(const [label,value] of [[t("Atoms used","使用原子"),keep.length+"/"+atoms.length],[t("Sums in [0,1]","窗内子和数"),sums.length.toLocaleString("en-US")],[t("Thickened coverage","加厚覆盖比例"),(coverage*100).toFixed(2)+"%"]]){const s=E("span");s.append(E("b","",value),document.createTextNode(label));stats.append(s);}
 $("sim-note").textContent=(atoms.length>16?t("Only the 16 largest retained atoms were enumerated. ","仅枚举截断以上最大的 16 枚原子。"):"")+t("Finite ordinary sample. Smaller atoms are omitted. The measured union depends on the radius. The paper uses a conditioned infinite law.","有限普通律样本省略截点以下的小原子。并集长度随加厚半径改变，论文的实际窗长采用条件化无限点列。");
}
function drawReview(){
 const count=data.lean.reduce((n,r)=>n+r.count,0),items=[
  [t("What was reviewed","独立审查范围"),t("The original nine have individual reports with predecessor theorems, proof repairs and counterexamples. Historical leads and open questions are identified separately.","最初九项逐一列有前人定理、证明补足与反例。研究方向表另标明待复核的历史线索与开放问题。"),t("Read all nine reviews","阅读九项独立审查"),en()?"proofs/original-nine.md":"proofs/original-nine.zh.md"],
  [t("What Lean checks","Lean 的实际覆盖"),t(count+" declarations in "+data.lean.length+" compiled modules cover specific mathematical steps. Probabilistic model inputs, full asymptotics and the 7900 budget retain paper or rational proofs.",data.lean.length+" 个已编译模块中的 "+count+" 条声明覆盖具体数学步骤。概率模型输入、完整渐近式与 7900 预算分别由纸笔或有理数证明支持。"),t("Declarations and axioms","逐条声明与公理"),"verification/lean.json"],
  [t("The constant 7900","7900 的复核"),t("A depth count proposed by ChatGPT sharpens the explicit upper bound. Two interval computations verify all thresholds, with the critical split at 32.","ChatGPT 提出的层数优化改善了全域上界。两套区间算法在分界 32 两侧验证了全部阈值。"),t("Proof and attribution","证明与贡献归属"),en()?"proofs/constant-7900.md":"proofs/chatgpt-7900.zh.md"],
  [t("Open problems and attribution","未决问题与贡献"),t("Optimal decay, full same-quotient cancellation and external priority remain open. The project records AI involvement in research, proofs, audit and editing.","最优衰减率、同商完整相消与外部优先权尚未确认。贡献说明披露了 AI 在研究、证明、审查和编辑中的参与。"),t("Read the review scope","阅读复核范围"),"REVIEW.md"]];
 const host=$("review-grid");host.replaceChildren();for(const [h,b,l,href] of items){const a=E("article");a.append(E("h3","",h),E("p","",b),link(l+" ↗",href.startsWith("proofs/")?href.replace(/\.md$/,".html"):href));host.append(a);}
 const formal=E("details","lines");formal.append(E("summary","",t("Expand the compiled declarations","展开核验过的形式化声明")));for(const m of data.lean){const section=E("article");section.append(link(m.path,m.path),E("p","id",m.names.join(" · ")));formal.append(section);}host.children[1].append(formal);
 host.children[2].append(E("p","",t("A second cross-review deducts the fictitious shallow rows and gives 6850.","定稿交叉复核进一步扣回虚拟浅层，得到 6850。")),link(t("Post-freeze proof ↗","定稿补证 ↗"),"proofs/publication-addenda.html"));
 const reports=E("div","dl");for(const [slug,title] of [["referee-windows",t("Windows","随机窗")],["referee-arithmetic",t("Arithmetic","算术")],["referee-hitting-energy",t("Hitting and energy","命中与能量")]])reports.append(link(title+" ↗","proofs/"+slug+".html"));host.children[0].append(reports);
 $("review-link").href=en()?"proofs/original-nine.html":"proofs/original-nine.zh.html";$("review-link").textContent=t("Nine original candidates ↗","最初九项逐项审查 ↗");
}
function update(){
 document.documentElement.lang=en()?"en":"zh-Hans";document.documentElement.dataset.theme=theme;
 document.querySelectorAll("[data-en][data-zh]").forEach(el=>el.textContent=el.dataset[en()?"en":"zh"]);
 document.title=t("Discrete Probability & Arithmetic","离散概率与算术")+" · 67–68";
 $("note-read").href=en()?"proofs/whole-line.html":"proofs/whole-line.zh.html";
 $("lang").textContent=en()?"中文":"English";$("theme").setAttribute("aria-label",t("Toggle light or dark appearance","切换深浅模式"));$("theme").setAttribute("aria-pressed",String(theme==="dark"));
 $("search").placeholder=t("Search a result, stage or topic","搜索编号、阶段、研究主题");$("search").setAttribute("aria-label",$("search").placeholder);
 $("next-seed").textContent=t("Next realization ↻","下一组样本 ↻");
 selectOptions($("filter"),[["all",t("All results","全部成果")],["candidate",t("Registered candidates","登记候选")],["review",t("Review supplements","外审补证")],["formal",t("Formal lemmas","形式引理")],["open",t("Open questions","开放与目标")]],$("filter").value||"all");
 $("filter").setAttribute("aria-label",t("Result type","成果类型"));
 selectOptions($("history-type"),[["rate",t("Pointwise exponent","逐点指数")],["p*","C · p*"],["β","C · β"],["α","C · α"]],$("history-type").value||"rate");
 selectOptions($("graph-select"),[...records.values()].reverse().map(r=>[r.id,r.id+" · "+name(r)]),$("graph-select").value||"R56-7900");
 paperCards();drawHero();drawLines();renderResults();drawGraph();drawHistory();drawSimulation();drawReview();
}
$("lang").onclick=()=>{lang=en()?"zh":"en";save("dpa-language",lang);update();};
$("theme").onclick=()=>{theme=theme==="dark"?"light":"dark";save("dpa-theme",theme);update();};
$("search").oninput=$("filter").onchange=()=>{limit=6;renderResults();};
$("more").onclick=()=>{limit+=20;renderResults();};$("graph-select").onchange=drawGraph;$("history-type").onchange=drawHistory;
["seed","depth","intensity","radius"].forEach(id=>$(id).oninput=drawSimulation);
$("next-seed").onclick=()=>{$("seed").value=(Number($("seed").value)+1)>>>0;drawSimulation();};
$("close-reader").onclick=()=>$("reader").close();$("reader").addEventListener("close",()=>{ $("reader-frame").removeAttribute("src"); });
update();
})();
