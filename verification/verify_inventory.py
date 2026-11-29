"""Check the archived v1.0.0 inventory using the original public Git commit."""
import json,hashlib,subprocess
from pathlib import Path
P=Path(__file__).resolve().parent
R=P.parent
def main():
 if not __debug__:raise SystemExit("Run without Python -O")
 z=json.loads((P/'v1.0.0-tree-audit.json').read_text())
 def git(*args):return subprocess.check_output(['git',*args],cwd=R)
 commit=z['audited_commit']
 names=set(git('ls-tree','-r','--name-only',commit).decode().splitlines())
 assert names==set(z['file_inventory'])
 for name,r in z['file_inventory'].items():
  data=git('show',commit+':'+name)
  assert hashlib.sha256(data).hexdigest()==r['sha256'] and len(data)==r['bytes'],name
 m=json.loads(git('show',commit+':supplement/manifest.json'))
 declared={}
 for e in m['entries']:
  for n,h in e['files'].items():declared['supplement/checks/'+e['id']+'/'+n]=h
 for n,h in m['rhomb_direct'].items():declared['supplement/checks/rhomb-direct/'+n]=h
 assert set(declared)=={n for n in names if n.startswith('supplement/checks/')}
 assert all(z['file_inventory'][n]['sha256']==h for n,h in declared.items())
 replay=json.loads((P/'final-replay.json').read_text())
 assert {r['id'] for r in replay}=={e['id'] for e in m['entries']}|{'rhomb-direct'}
 assert all(r['status']=='PASS' for r in replay)
 for r in json.loads((P/'check-receipts.json').read_text()):
  assert r['status']=='PASS'
  log=P/'original-check-outputs'/(r['id']+'.txt')
  assert hashlib.sha256(log.read_bytes()).hexdigest()==r['original_log_sha256']
  if r['output']:
   f=P/'original-check-outputs'/r['output']['filename']
   assert hashlib.sha256(f.read_bytes()).hexdigest()==r['output']['original_sha256']
 print('PASS: actual Git file count',len(names),'declared certificate inputs',len(declared),'portable checks',len(replay))
if __name__=='__main__':main()
