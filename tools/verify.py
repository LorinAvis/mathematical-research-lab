"""Reproduce public numerical certificates, inspect the catalogue and check release hashes."""
import argparse
import graphlib
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import site_data

ROOT=Path(__file__).resolve().parents[1]
MANIFEST=ROOT/'verification/files.json'
SKIP={'.git','__pycache__','.lake','_site','node_modules'}
def j(path):return json.loads(path.read_text(encoding='utf8'))
def require(check,message):
    if not check: raise ValueError(message)

def release_files():
    for path,dirs,files in os.walk(ROOT):
        dirs[:]=sorted(d for d in dirs if d not in SKIP)
        for name in sorted(files):
            p=Path(path)/name
            if p!=MANIFEST and p.suffix!='.pyc':yield p

def manifest():
    return {p.relative_to(ROOT).as_posix():hashlib.sha256(p.read_bytes()).hexdigest() for p in release_files()}

def checked_python(path,*args):
    cmd=[sys.executable,'-B',str(path),*map(str,args)]
    ret=subprocess.run(cmd,cwd=ROOT,stdout=subprocess.PIPE,stderr=subprocess.PIPE,encoding='utf8')
    if ret.returncode:raise RuntimeError(path.name+'\n'+ret.stdout+ret.stderr)
    return ret.stdout

def check(full):
    files=list(release_files())
    for p in files:
        require(not p.is_symlink() and p.suffix.lower() not in {'.zip','.7z','.tar','.olean','.log','.aux'},f'Unexpected public file {p.name}')
        if p.suffix.lower() in {'.md','.tex','.json','.js','.cjs','.html','.css','.py','.lean','.toml','.yml','.bib'}:
            content=p.read_text(encoding='utf-8-sig')
            require(not re.search(r'(?i)[a-z]:[/\\](?:users|codex|windows|documents and settings)[/\\]|file:///(?:[a-z]:|home/|users/)|-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----',content),'Private location or key material in '+p.name)
            require(not re.search(r'(?<![A-Za-z])(?:ghp_|github_pat_|sk-proj-)[A-Za-z0-9_]{28,}',content),'Credential-like text in '+p.name)
    nodes=j(ROOT/'data/claim-index.json')
    supplements=j(ROOT/'data/review-additions.json')
    selected=j(ROOT/'data/whole-line.json')
    require(len(selected)==17 and {r['stage'] for r in selected}==set(range(57,69)),'Reading path')
    require([r['id'] for r in selected if r['status']=='open']==['S68-OPEN-G'],'Open question')
    lookup={r['id']:r for r in nodes+supplements+selected}
    for row in selected:
        require(all(x not in lookup for x in row['other_inputs']),row['id']+' hidden dependency')
        require(not row['candidate'] and row['source'].startswith('stage'+str(row['stage'])+'/'),'Selection boundary')
    require(len(nodes)==815 and len(lookup)==len(nodes)+len(supplements)+len(selected),'Unexpected index membership')
    require(len([r for r in nodes if r['candidate']])==20,'Registry total')
    require(len(j(ROOT/'data/original-nine.json'))==9,'Original registry')
    for row in lookup.values():
        require(all(p in lookup for p in row['dependencies']),row['id']+' has an unknown dependency')
        require(re.fullmatch('[0-9a-f]{64}',row['sha256']),row['id']+' has an invalid digest')
    list(graphlib.TopologicalSorter({k:r['dependencies'] for k,r in lookup.items()}).static_order())
    for row in supplements:
        if row['container']=='release':require(hashlib.sha256((ROOT/row['source']).read_bytes()).hexdigest()==row['sha256'],row['id'])
    notes=j(ROOT/'data/working-notes.json')
    witnesses=notes['source_sha256']
    entries={r['id']:r for r in notes['entries']}
    require(len(entries)==len(notes['entries']),'Duplicate working note ID')
    require(all(re.fullmatch('[0-9a-f]{64}',digest) for digest in witnesses.values()),'Invalid source digest')
    require(set(witnesses)=={x for r in entries.values() for x in r['witnesses']},'Source inventory mismatch')
    local_files={p.relative_to(ROOT).as_posix() for p in files}
    graph={}
    for key,r in entries.items():
        require(r['text'] and all(x in local_files for x in r['text']+r['local_checks']),key+' missing file')
        require(all(x in entries and entries[x]['scope']!='counterexample' for x in r['dependencies']),key+' invalid input')
        graph[key]=r['dependencies']
    list(graphlib.TopologicalSorter(graph).static_order())
    print(len(entries),'working note records,',len(witnesses),'source fingerprints')
    for fname in ('budget8400','verify7900','scale_exponents','review_corollaries','whole_line',
                  'sign_peaks','sign_grid','energy_midpoint','window_band'):
        out=json.loads(checked_python(ROOT/f'verification/{fname}.py'))
        require(out==j(ROOT/f'verification/{fname}.json'),'Numerical receipt mismatch: '+fname)
    for witness in j(ROOT/'papers/poisson-windows/sources.json')['publication_sources']:
        require(hashlib.sha256((ROOT/witness['path']).read_bytes()).hexdigest()==witness['sha256'],witness['path'])
    for p in j(ROOT/'data/papers.json'):
        d=ROOT/'papers'/p['slug']
        for name in ['main.tex','paper.pdf','zh.md','zh.html','zh.pdf','sources.json','credits.md','verify.py']:
            require((d/name).is_file(),p['slug']+'/'+name)
        for name in ('paper.pdf','zh.pdf'):require((d/name).read_bytes().startswith(b'%PDF-'),name)
        if p['slug']=='poisson-windows':
            out=checked_python(d/'verify.py',*(['--full'] if full else []))
            if full:require(json.loads(out)==j(d/'verified.json'),'Window receipt mismatch')
        else:checked_python(d/'verify.py')
        print('passed',p['slug'])
    lean=j(ROOT/'verification/lean.json')
    covered={r['path'] for r in lean['modules']}
    expect={p.relative_to(ROOT).as_posix() for p in [*(ROOT/'lean').glob('*.lean'),*(ROOT/'papers').glob('*/*/*.lean')]}
    require(covered==expect,'Incomplete Lean source inventory')
    for r in lean['modules']:
        require(hashlib.sha256((ROOT/r['path']).read_bytes()).hexdigest()==r['sha256'],r['path'])
        require(bool(r['declarations']) and all(set(a)<={'propext','Quot.sound','Classical.choice'} for a in r['declarations'].values()),r['path'])
    require(site_data.js_bytes()==(ROOT/'site/data.js').read_bytes(),'Stale site data')
    for paper in j(ROOT/'data/papers.json'):
        for source in (ROOT/'papers'/paper['slug']).glob('*.tex'):
            for name in re.findall(r'\\input\{([^}]+)\}',source.read_text(encoding='utf8')):
                require((source.parent/(name if name.endswith('.tex') else name+'.tex')).is_file(),source.name+' input '+name)
    print(len(nodes),'archived nodes,',len(supplements),'review additions,',len(selected),'later records,',len(files),'public files checked')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--full',action='store_true',help='Recompute the complete signed-count and Fourier grids')
    p.add_argument('--write-manifest',action='store_true',help='Record current release hashes after successful checks')
    opt=p.parse_args()
    if not __debug__:raise RuntimeError('Run with assertions enabled')
    check(opt.full)
    current=manifest()
    if opt.write_manifest:MANIFEST.write_text(json.dumps(current,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    else:
        expected=j(MANIFEST)
        require(current==expected,'Manifest differences: '+str(sorted(k for k in current.keys()|expected.keys() if current.get(k)!=expected.get(k))[:12]))
    print('Release manifest verified.')
