"""Copy the reviewable static site and its evidence into an empty output directory."""
import argparse
import shutil
from pathlib import Path
import site_data

ROOT=Path(__file__).resolve().parents[1]
FILES=('index.html','LICENSE.md','LICENSE-MIT.txt','THIRD_PARTY_NOTICES.md','LITERATURE_LINKS.zh.md','.gitattributes','.gitignore','.nojekyll','README.md','README.zh.md','RESULTS.md','RESULTS.zh.md','REVIEW.md',
       'CONTRIBUTIONS.md','CITATION.md','references.bib','CHANGELOG.md','PUBLICATION.md','THIRD_PARTY.md')
DIRECTORIES=('licenses','site','papers','data','lean','proofs','verification','tools','.github')

def copy_site(output):
    output=output.resolve()
    if output.exists() and (not output.is_dir() or any(output.iterdir())):
        raise ValueError('Choose an empty destination.')
    if any(output==ROOT/name or (ROOT/name) in output.parents for name in DIRECTORIES):
        raise ValueError('The site output must be separate from the selected content.')
    output.mkdir(parents=True,exist_ok=True)
    if (ROOT/'site/data.js').read_bytes()!=site_data.js_bytes():
        raise ValueError('The offline data script is stale. Run python tools/site_data.py.')
    for name in FILES: shutil.copyfile(ROOT/name,output/name)
    ignore=shutil.ignore_patterns('__pycache__','*.pyc','.lake','*.olean','*.log','node_modules')
    for name in DIRECTORIES: shutil.copytree(ROOT/name,output/name,ignore=ignore)
    (output/'.nojekyll').touch()
    print(sum(1 for p in output.rglob('*') if p.is_file()),'static files')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--out',type=Path,default=ROOT/'_site')
    copy_site(p.parse_args().out)
