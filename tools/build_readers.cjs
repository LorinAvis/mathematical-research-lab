/* Build offline paper and referee-report readers with embedded mathematics. */
const fs = require('node:fs');
const path = require('node:path');
const { pathToFileURL } = require('node:url');

const root = path.resolve(__dirname, '..');
const vendor = path.join(root, 'site', 'vendor', 'katex');
const katex = require(path.join(vendor, 'katex.min.js'));
const papers = ['poisson-windows', 'multitarget-hitting', 'affine-prime-gates', 'energy-tail'];

function options(args) {
  const result = { slugs: [], htmlOnly: false, reports: false, modules: null, chrome: process.env.CHROME_BIN };
  while (args.length) {
    const arg = args.shift();
    if (arg === '--html-only') result.htmlOnly = true;
    else if (arg === '--notes') result.notes = true;
    else if (arg === '--reports') result.reports = true;
    else if (arg === '--modules' || arg === '--chrome' || arg === '--font-dir') {
      if (!args.length || args[0].startsWith('--')) throw new Error('Missing value for ' + arg);
      result[arg === '--font-dir' ? 'fontDir' : arg.slice(2)] = path.resolve(args.shift());
    } else if (papers.includes(arg)) result.slugs.push(arg);
    else throw new Error('Usage: node tools/build_readers.cjs [--modules <node_modules>] ' +
      '[--chrome <executable>] [--font-dir <pinned-fonts>] [--html-only] [--reports] [--notes] [' + papers.join(' | ') + ']');
  }
  if (!result.slugs.length && !result.reports && !result.notes) result.slugs = papers;
  return result;
}

function packageEntry(name, modules) {
  return require.resolve(name, { paths: modules ? [path.dirname(modules), root] : [root] });
}

function embeddedFontStyles() {
  let count = 0;
  const style = fs.readFileSync(path.join(vendor, 'katex.min.css'), 'utf8');
  const embedded = style.replace(/@font-face\s*\{[^}]*\}/g, (rule) => {
    const match = rule.match(/url\((?:["']?)(fonts\/[A-Za-z0-9_-]+\.woff2)(?:["']?)\)/);
    if (!match) throw new Error('Missing WOFF2 face in bundled KaTeX');
    const bytes = fs.readFileSync(path.join(vendor, match[1])).toString('base64');
    count++;
    return rule.replace(/src\s*:[^;}]+/, "src:url(data:font/woff2;base64," + bytes + ") format('woff2')");
  });
  if (!count || /url\((?:["']?)fonts\//.test(embedded)) throw new Error('Unresolved math font');
  return embedded;
}

function escapeHTML(s) {
  return String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;');
}

/* Protect math before GFM table/escape processing, while preserving fenced and inline code. */
function typesetMarkdown(source, marked) {
  const parts = [], slots = [];
  let i = 0;
  const token = (n) => 'ZQREADERMATHTOKEN' + n + 'QZ';
  if (source.includes('ZQREADERMATHTOKEN')) throw new Error('Reserved reader token in manuscript');
  function closeAt(start, delimiter) {
    for (let j = source.indexOf(delimiter, start); j >= 0; j = source.indexOf(delimiter, j + 1)) {
      let back = j;
      while (back > start && source[back-1] === '\\') back--;
      if ((j-back) % 2 === 0) return j;
    }
    return -1;
  }
  while (i < source.length) {
    if (i === 0 || source[i-1] === '\n') {
      const fence = /^( {0,3})(\x60{3,}|~{3,})[^\n]*(?:\n|$)/.exec(source.slice(i));
      if (fence) {
        const end = new RegExp('^ {0,3}' + fence[2][0] + '{' + fence[2].length + ',}[ \\t]*(?:\\n|$)', 'm')
          .exec(source.slice(i+fence[0].length));
        const last = end ? i + fence[0].length + end.index + end[0].length : source.length;
        parts.push(source.slice(i, last)); i = last; continue;
      }
    }
    if (source.charCodeAt(i) === 96) {
      let j = i + 1;
      while (source.charCodeAt(j) === 96) j++;
      const end = source.indexOf(source.slice(i, j), j);
      if (end >= 0) {
        parts.push(source.slice(i, end+j-i)); i = end+j-i; continue;
      }
    }
    if (source.startsWith('\\$', i) || source.startsWith('\\\\', i)) {
      parts.push(source.slice(i,i+2)); i += 2; continue;
    }
    let open, close, display;
    if (source.startsWith('$$', i)) [open, close, display] = ['$$','$$',true];
    else if (source.startsWith('\\[', i)) [open, close, display] = ['\\[','\\]',true];
    else if (source.startsWith('\\(', i)) [open, close, display] = ['\\(','\\)',false];
    else if (source[i] === '$') [open, close, display] = ['$','$',false];
    else { parts.push(source[i++]); continue; }
    const end = closeAt(i+open.length, close);
    if (end < 0) throw new Error('Unclosed math delimiter at source offset ' + i);
    const tex = source.slice(i+open.length, end).trim();
    if (!tex) throw new Error('Empty formula at source offset ' + i);
    slots.push({display, html:katex.renderToString(tex, {
      displayMode:display, output:'htmlAndMathml', throwOnError:true, trust:false, strict:'ignore'
    })});
    parts.push(token(slots.length-1)); i = end + close.length;
  }
  let html = marked.parse(parts.join(''), { gfm:true, breaks:false });
  for (const [n, item] of slots.entries()) {
    const key = token(n);
    const separate = new RegExp('<p>\\s*' + key + '\\s*</p>', 'g');
    if (item.display && separate.test(html)) {
      html = html.replace(separate, () => '<div class="display-formula">' + item.html + '</div>');
    } else {
      html = html.replaceAll(key, () => item.display
        ? '<span class="display-formula">' + item.html + '</span>'
        : '<span class="inline-formula">' + item.html + '</span>');
    }
  }
  html = html.replace(/<table>/g, '<div class="table-frame"><table>')
    .replace(/<\/table>/g, '</table></div>');
  if (html.includes('ZQREADERMATHTOKEN')) throw new Error('Unresolved math placeholder');
  return { html, formulas:slots.length };
}

const readerCSS = [
  '*{box-sizing:border-box}html{background:#f6f4ee;color:#252b2b;font-synthesis:none}',
  'body{margin:0;font-family:"Noto Serif CJK SC","Source Han Serif SC","Songti SC",SimSun,serif;line-height:1.82;font-size:17px}',
  'main{width:min(100%,54rem);margin:2rem auto;padding:2.7rem clamp(1.1rem,5vw,4rem) 3.5rem;background:white}',
  'h1,h2,h3,nav,th{font-family:"Noto Sans CJK SC","Microsoft YaHei","PingFang SC",sans-serif}',
  'h1{font-size:clamp(1.6rem,4.3vw,2.4rem);letter-spacing:-.02em;line-height:1.38;margin:.6em 0 .8em;color:#173d39}',
  'h2{font-size:1.38em;color:#1c4741;margin:1.65em 0 .55em;line-height:1.45}h3{font-size:1.09em;margin:1.3em 0 .45em}',
  'p{margin:.7em 0}li{margin:.3em 0}h1,h2,h3{break-after:avoid-page}p,li{orphans:2;widows:2}',
  'a{color:#205b54;text-underline-offset:.17em;overflow-wrap:anywhere}nav{font-size:.8rem;margin:0 0 1rem;padding:0 0 .75rem;border-bottom:1px solid #9db2a6}',
  'nav a{margin-right:1.2em;text-decoration:none}table{border-collapse:collapse;max-width:100%;margin:1.2em 0;font-size:.92em}td,th{padding:.4em .65em;vertical-align:top;border-bottom:1px solid #d6ded7;text-align:left}thead{display:table-header-group}',
  'blockquote{margin:.7em 0;padding:0 1em;border-left:2px solid #8ba99c}code,pre{font-family:"Cascadia Mono",Consolas,monospace;font-size:.9em}pre{white-space:pre-wrap;overflow-wrap:anywhere}',
  '.katex{font-size:1.03em}.display-formula{display:block;max-width:100%;overflow-x:auto;padding:.12em 0;margin:.75em 0;break-inside:avoid}',
  '.table-frame{max-width:100%;overflow-x:auto}.display-formula .katex-display{margin:.12em 0}.display-formula .katex-display>.katex{width:max-content;min-width:100%}.display-formula .katex-display>.katex>.katex-html{display:inline-block;width:max-content;text-align:initial}',
  '@media screen and (max-width:36rem){.inline-formula{display:inline-block;max-width:100%;overflow-x:auto;vertical-align:middle;padding:.08em 0;margin:-.08em 0}article{overflow-wrap:anywhere}main{margin:0 auto;padding-top:1.2rem}nav a{display:inline-block}}',
  '@page{size:A4;margin:16mm 17mm 18mm}',
  '@media print{html,body{background:white}body{font-size:10.5pt;line-height:1.60}main{width:auto;margin:0;padding:0}nav{display:none}h1{font-size:22pt;margin:0 0 6mm}h2{font-size:14pt;margin:5mm 0 2mm}h3{font-size:11.5pt}p{margin:2mm 0}a{color:#203d39;text-decoration:none}.table-frame{display:contents}table{font-size:.88em}tr,.display-formula{break-inside:avoid-page}.display-formula{overflow:visible;margin:2.6mm 0}ul,ol{padding-left:1.65em}}'
].join('\n');

const paperNav = '<nav aria-label="论文文件"><a href="zh.pdf">中文 PDF</a><a href="paper.pdf">English PDF</a>' +
  '<a href="zh.md">中文原稿</a></nav>';

const fontCredit = [
  'site/vendor/katex/LICENSE',
  'site/vendor/katex/fonts/OFL-1.1.txt',
].map(file => fs.readFileSync(path.join(root, file), 'utf8')).join('\n');
const readerNotice = '<!-- KaTeX fonts: Copyright (c) 2009-2010 Design Science, Inc.; ' +
  'Copyright (c) 2014-2018 Khan Academy.\n' + fontCredit + '\n-->\n';

function documentHTML(title, body, mathCSS, language, nav) {
  return '<!doctype html><html lang="' + language + '"><head><meta charset="utf-8">' +
    '<meta name="viewport" content="width=device-width,initial-scale=1"><title>' + escapeHTML(title) +
    '</title>' + readerNotice + '<style>' + mathCSS + '\n' + readerCSS + '</style></head><body><main>' +
    nav + '<article>' + body + '</article></main></body></html>';
}

function buildReader(directory, stem, marked, css, language, nav) {
  const source = fs.readFileSync(path.join(directory,stem+'.md'),'utf8').replace(/\r\n/g,'\n');
  const title = source.match(/^#\s+([^\n]+)$/m);
  if (!title) throw new Error('Missing title: ' + stem);
  const output = typesetMarkdown(source,marked);
  const html = documentHTML(title[1],output.html,css,language,nav);
  fs.writeFileSync(path.join(directory,stem+'.html'),html,'utf8');
  return {html, formulas:output.formulas};
}

function readPrintFonts(directory) {
  if (!directory) throw new Error('PDF output requires --font-dir. See THIRD_PARTY_NOTICES.md.');
  const manifest = require('../verification/source-han-fonts.json');
  const crypto = require('node:crypto');
  return manifest.fonts.map(font => {
    const bytes = fs.readFileSync(path.join(directory, font.file));
    const hash = crypto.createHash('sha256').update(bytes).digest('hex');
    if (hash !== font.sha256) throw new Error('Unexpected font bytes: ' + font.file);
    return {...font, bytes};
  });
}

async function printPDF(browser, html, directory, expected, fonts) {
  // Serve in memory so resolved file paths can never become PDF link annotations.
  const page = await browser.newPage({ viewport:{width:665,height:900} });
  const virtual = 'https://reader.invalid/print';
  try {
    const printCSS = fonts.map(font =>
      '@font-face{font-family:"' + font.family + '";font-weight:' + font.weight +
      ';src:url("/fonts/' + font.file + '") format("opentype")}').join('\n') +
      '\n@media print{body,code,pre{font-family:"Release Serif","Release Sans"}' +
      'h1,h2,h3,nav,th{font-family:"Release Sans","Release Serif"}' +
      '.katex .cjk_fallback{font-family:"Release Serif","Release Sans"}}';
    const content = html.replace('</head>', '<style>' + printCSS + '</style></head>');
    const fontRoutes = new Map(fonts.map(font => [new URL('/fonts/' + font.file, virtual).href, font.bytes]));
    await page.route('**/*', route => {
      const url = route.request().url();
      if (url === virtual) return route.fulfill({body:content,contentType:'text/html; charset=utf-8'});
      const font = fontRoutes.get(url);
      return font ? route.fulfill({body:font,contentType:'font/otf'}) : route.abort();
    });
    await page.goto(virtual, {waitUntil:'load'});
    await page.emulateMedia({media:'print'});
    await page.evaluate(async () => {
      await Promise.all(Array.from(document.fonts).filter(font => font.family.includes('Release ')).map(font => font.load()));
      await document.fonts.ready;
    });
    const qa = await page.evaluate(() => {
      const links = [...document.querySelectorAll('a[href]')];
      for (const link of links) {
        const href = link.getAttribute('href');
        if (!/^https?:\/\//i.test(href)) link.removeAttribute('href');
      }
      const width = document.querySelector('article').getBoundingClientRect().width;
      let minScale = 1;
      for (const row of document.querySelectorAll('.display-formula')) {
        const math = row.querySelector('.katex-html');
        if (!math) continue;
        const w = math.getBoundingClientRect().width;
        if (w > width - 2) {
          const scale = (width-2)/w;
          minScale = Math.min(minScale, scale);
          row.style.fontSize = (parseFloat(getComputedStyle(row).fontSize) * scale) + 'px';
        }
      }
      const maxWidth = [...document.querySelectorAll('article .katex-html, article table')]
        .reduce((v,el) => Math.max(v,el.getBoundingClientRect().width), 0);
      return { formulas:document.querySelectorAll('article math').length,
        errors:document.querySelectorAll('.katex-error').length,
        overflow:Math.max(0,maxWidth-width), minScale };
    });
    if (qa.formulas !== expected || qa.errors || qa.overflow > 2 || qa.minScale < .55) {
      throw new Error('Print layout check failed: ' + JSON.stringify(qa));
    }
    await page.pdf({ path:path.join(directory,'zh.pdf'), preferCSSPageSize:true,
      printBackground:true, tagged:true, outline:true });
    return qa;
  } finally { await page.close(); }
}

async function main() {
  const args = options(process.argv.slice(2));
  const { marked } = await import(pathToFileURL(packageEntry('marked', args.modules)).href);
  const css = embeddedFontStyles();
  const fonts = !args.htmlOnly && args.slugs.length ? readPrintFonts(args.fontDir) : [];
  let browser;
  if (!args.htmlOnly && args.slugs.length) {
    const { chromium } = require(packageEntry('playwright', args.modules));
    const launch = args.chrome ? {executablePath:args.chrome} : {channel:'chrome'};
    browser = await chromium.launch({...launch,headless:true});
  }
  try {
    for (const slug of args.slugs) {
      const directory = path.join(root,'papers',slug);
      const {html,formulas} = buildReader(directory,'zh',marked,css,'zh-CN',paperNav);
      const qa = browser ? await printPDF(browser,html,directory,formulas,fonts) : {formulas};
      console.log(slug + ' ' + JSON.stringify(qa));
    }
    if (args.notes) {
      const directory = path.join(root,'proofs');
      for (const [stem,language,other,label] of [
        ['whole-line','en','whole-line.zh','中文'], ['whole-line.zh','zh-CN','whole-line','English']
      ]) {
        const nav='<nav><a href="../index.html#whole-line">← Research site / 科研网站</a><a href="'+other+'.html">'+label+'</a><a href="'+stem+'.md">Markdown</a></nav>';
        const {formulas}=buildReader(directory,stem,marked,css,language,nav);
        console.log(stem+' '+JSON.stringify({formulas}));
      }
    }
    if (args.reports) {
      const directory = path.join(root,'proofs');
      const en = '<nav aria-label="Report files"><a href="original-nine.zh.html" lang="zh-CN">中文详报</a>' +
        '<a href="original-nine.md">English Markdown</a><a href="original-nine.zh.md" lang="zh-CN">中文原稿</a></nav>';
      const zh = '<nav aria-label="审查报告文件"><a href="original-nine.html" lang="en">English summary</a>' +
        '<a href="original-nine.zh.md">中文原稿</a><a href="original-nine.md" lang="en">English Markdown</a></nav>';
      for (const [stem,language,nav] of [['original-nine','en',en],['original-nine.zh','zh-CN',zh]]) {
        const {formulas} = buildReader(directory,stem,marked,css,language,nav);
        console.log(stem + ' ' + JSON.stringify({formulas}));
      }
      for (const [stem,language] of [['constant-7900','en'],['chatgpt-7900.zh','zh-CN'],['publication-addenda','en'],['referee-windows','en'],['referee-arithmetic','en'],['referee-hitting-energy','en']]) {
        const nav='<nav><a href="../index.html">← Research site / 科研网站</a><a href="'+stem+'.md">Markdown</a></nav>';
        const {formulas}=buildReader(directory,stem,marked,css,language,nav);
        console.log(stem+' '+JSON.stringify({formulas}));
      }
    }
  } finally { if (browser) await browser.close(); }
}
main().catch(e => { console.error(e); process.exitCode=1; });
