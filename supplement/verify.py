"""Verify the accompanying certificates in temporary isolated directories."""
import argparse,hashlib,json,shutil,subprocess,sys,tempfile
from pathlib import Path
BASE=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 if not __debug__:
  raise SystemExit('Verification requires assertions; do not use python -O or PYTHONOPTIMIZE.')
 p=argparse.ArgumentParser();p.add_argument('--group',choices=['all','rhomb','snub','truncated','hex'],default='all');p.add_argument('--external-archive',type=Path);p.add_argument('--solver-dir',type=Path);p.add_argument('--output',type=Path,default=Path('verification-results.json'));a=p.parse_args()
 m=json.loads((BASE/'manifest.json').read_text());results=[]
 for row in m['entries']:
  if a.group not in ('all',row['group']):continue
  with tempfile.TemporaryDirectory(prefix='identifying-codes-') as t:
   d=Path(t);src=BASE/'checks'/row['id']
   for name,h in row['files'].items():
    f=src/name;assert sha(f)==h,(row['id'],name)
    target=d/name;target.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(f,target)
   for name,h in row['external'].items():
    assert a.external_archive and sha(a.external_archive)==h,'Supply the exact source archive cited in the manifest.'
    shutil.copyfile(a.external_archive,d/name)
   args=row['args'].copy()
   if '--solver-dir' in args and a.solver_dir:args[args.index('--solver-dir')+1]=str(a.solver_dir.resolve())
   print(row['id'],flush=True);z=subprocess.run([sys.executable,'-E','-B',row['entry'],*args],cwd=d,check=True)
   assert all(sha(d/name)==h for name,h in row['files'].items()),row['id']
   if '--output' in args:
    data=json.loads((d/args[args.index('--output')+1]).read_text())
    assert all(data.get(k)==v for k,v in row['expected'].items()),(row['id'],row['expected'],data)
   results.append({'id':row['id'],'status':'PASS'});a.output.write_text(json.dumps(results,indent=2))
 if a.group in ('all','rhomb'):
  d=BASE/'checks'/'rhomb-direct'
  assert all(sha(d/n)==h for n,h in m['rhomb_direct'].items())
  subprocess.run([sys.executable,'-E','-B','verify_direct.py','symmetry-gap-2026-11-28.json','--negative'],cwd=d,check=True)
  subprocess.run([sys.executable,'-E','-B','verify_upper.py','upper-witness-2026-11-28.json'],cwd=d,check=True)
  results.append({'id':'rhomb-direct','status':'PASS'});a.output.write_text(json.dumps(results,indent=2))
 print('PASS',len(results))
if __name__=='__main__':main()
