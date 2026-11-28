"""Optional local comparison to the sealed archives. No extraction or modifications."""
import argparse
import hashlib
import json
from pathlib import Path
from zipfile import ZipFile

ROOT=Path(__file__).resolve().parents[1]
def read(stem):
    return json.loads((ROOT/'data'/(stem+'.json')).read_text(encoding='utf8'))

def check(role,path,archives):
    expected=next(x for x in archives if x['role']==role)
    with path.open('rb') as f:
        if hashlib.file_digest(f,'sha256').hexdigest()!=expected['sha256']:
            raise ValueError('Archive hash mismatch for '+role)
    count=0
    if role!='review-report':
        with ZipFile(path) as z:
            if role=='historical':
                for row in read('claim-index')+[r for r in read('review-additions') if r['container']=='historical']:
                    if hashlib.sha256(z.read(row['source'])).hexdigest()!=row['sha256']:
                        raise ValueError(row['id'])
                    count+=1
            if role=='aggregate':
                members=set(z.namelist())
                for row in read('claim-index'):
                    if row['archive_card'] not in members: raise ValueError(row['id'])
                    count+=1
            if role=='review-attachments':
                for row in read('review-additions'):
                    if row['container']=='review-attachments':
                        if hashlib.sha256(z.read(row['source'])).hexdigest()!=row['sha256']:
                            raise ValueError(row['id'])
                        count+=1
    print(role,expected['sha256'],count,'indexed references checked')

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__)
    roles=['historical','aggregate','review-attachments','review-report']
    for role in roles:p.add_argument('--'+role,type=Path)
    args=vars(p.parse_args())
    if not any(args.values()):p.error('Supply at least one archive.')
    for role in roles:
        if args[role.replace('-','_')]:check(role,args[role.replace('-','_')],read('provenance')['archives'])
