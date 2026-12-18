"""Create an offline data script without depending on file:// fetch or a web service."""
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]

def contents():
    def read(stem):
        return json.loads((ROOT/'data'/(stem+'.json')).read_text(encoding='utf8'))
    claims=read('claim-index')+read('review-additions')+read('whole-line')
    # Links to the full member records are preserved in the JSON index.
    fields=('id','title','statement','stage','type','status','topic','tags','candidate','dependencies','source','sha256','en','other_inputs')
    lean=json.loads((ROOT/'verification/lean.json').read_text(encoding='utf8'))
    papers=read('papers')
    for paper in papers:
        paper['texSources']=sorted(p.name for p in (ROOT/'papers'/paper['slug']).glob('*.tex'))
    return dict(papers=papers,candidates=read('candidates'),lines=read('research-lines'),
                history=read('history'),claims=[{k:r[k] for k in fields if k in r} for r in claims],
                lean=[{'path':r['path'],'count':len(r['declarations']),'names':list(r['declarations'])} for r in lean['modules']])

def js_bytes():
    return ('window.RELEASE_DATA='+json.dumps(contents(),ensure_ascii=False,separators=(',',':')).replace('<','\\u003c')+';\n').encode('utf8')

if __name__=='__main__':
    (ROOT/'site/data.js').write_bytes(js_bytes())
