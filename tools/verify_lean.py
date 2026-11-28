"""Compile each published module and ask the Lean kernel for every public theorem's axioms."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory

ROOT=Path(__file__).resolve().parents[1]
ALLOWED={'propext','Quot.sound','Classical.choice'}
REV='c44e0c8ee63ca166450922a373c7409c5d26b00b'

def verify(path, lean, libraries):
    data=path.read_bytes()
    code=data.decode('utf-8-sig')
    namespaces=re.findall(r'^namespace ([A-Za-z0-9_.]+)',code,re.M)
    if len(set(namespaces))!=1:
        raise ValueError(f'Unsupported namespace structure in {path.name}')
    decl=[namespaces[0]+'.'+x for x in re.findall(r'^(?:theorem|lemma) ([^\s(:{]+)',code,re.M)]
    if not decl:
        raise ValueError(f'Empty declaration list in {path.name}')
    with TemporaryDirectory() as tmp:
        work=Path(tmp)
        (work/path.name).write_bytes(data)
        env={**os.environ,'LEAN_PATH':os.pathsep.join([str(work)]+libraries)}
        def run(*args):
            res=subprocess.run([lean,'-j','2',*args],cwd=work,env=env,capture_output=True,encoding='utf-8')
            if res.returncode or 'declaration uses' in res.stdout and 'sorry' in res.stdout:
                raise RuntimeError(path.name+'\n'+res.stdout+res.stderr)
            return res.stdout
        run('-o',path.stem+'.olean',path.name)
        (work/'AuditDeclarations.lean').write_text('import '+path.stem+'\n'+''.join('#print axioms '+d+'\n' for d in decl),encoding='utf-8')
        printed=run('AuditDeclarations.lean')
        axioms={}
        for d in decl:
            result=re.search(re.escape("'"+d+"'")+r" (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",printed)
            if not result:
                raise ValueError(f'No kernel report for {d}')
            used=sorted(filter(None,(result[1] or '').split(', ')))
            if not set(used)<=ALLOWED:
                raise ValueError(f'Unexpected axioms for {d}: {used}')
            axioms[d]=used
    return dict(path=path.relative_to(ROOT).as_posix(),sha256=hashlib.sha256(data).hexdigest(),declarations=axioms)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--lean',default=shutil.which('lean'))
    parser.add_argument('--packages',type=Path,help='Directory of Lake dependency checkouts')
    parser.add_argument('--receipt',type=Path)
    parser.add_argument('--lib',action='append',type=Path,default=[],help='Additional compiled modules from the pinned dependency checkout')
    parser.add_argument('--jobs',type=int,default=2)
    args=parser.parse_args()
    version=subprocess.check_output([args.lean,'--version'],encoding='utf8').strip()
    if 'version 4.19.0,' not in version: raise RuntimeError(version)
    packages=(args.packages or ROOT/'lean/.lake/packages').resolve()
    revision=subprocess.check_output(['git','-C',packages/'mathlib','rev-parse','HEAD'],encoding='utf8').strip()
    if revision!=REV: raise ValueError('Unexpected mathlib revision: '+revision)
    libs=[str(p.resolve()) for p in packages.glob('*/.lake/build/lib/lean')]
    def audit_one(file):
        # A partial dependency build can shadow a complete namespace in Lean.
        # Try each immutable overlay alone only when the default build lacks a module.
        alternatives=[libs]+[[str(p.resolve())]+libs for p in args.lib]
        for num,paths in enumerate(alternatives):
            try:
                return verify(file,args.lean,paths)
            except RuntimeError as err:
                if num+1==len(alternatives) or 'object file' not in str(err) or 'does not exist' not in str(err):
                    raise
    files=sorted([*(ROOT/'lean').glob('*.lean'),*(ROOT/'papers').glob('*/*/*.lean')])
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        modules=list(pool.map(audit_one,files))
    receipt={'lean':'4.19.0','mathlib':revision,'modules':modules}
    if args.receipt:
        args.receipt.write_text(json.dumps(receipt,ensure_ascii=False,indent=2)+'\n',encoding='utf8')
    print(sum(len(item['declarations']) for item in modules),'declarations verified in',len(modules),'modules.')
