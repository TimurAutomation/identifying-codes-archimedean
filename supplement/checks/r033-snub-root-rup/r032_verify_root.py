"""Root-cached proof replay, using existing checked encoding and frozen trace."""
import argparse,json,hashlib,subprocess,time
from pathlib import Path
def main():
    p=argparse.ArgumentParser()
    for x in ('encoding','proof','cnf','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();e=json.loads(Path(a.encoding).read_text());q=json.loads(Path(a.proof).read_text());cnf=Path(a.cnf);pr=Path(a.proof).parent/q['proof']
    assert e['status']=='ENCODING_PASS' and q['status']=='UNSAT_UNCHECKED'
    assert e['bound']==q['bound'] and hashlib.sha256(cnf.read_bytes()).hexdigest()==q['cnf_sha256']==e['sha256']
    exe=Path('rup-root.exe').resolve();subprocess.run(['rustc','--edition=2021','-C','opt-level=3','r032_rup_root.rs','-o',str(exe)],check=True)
    Path('tiny.cnf').write_text('p cnf 2 4\n1 2 0\n-1 2 0\n1 -2 0\n-1 -2 0\n')
    Path('tiny.drat').write_text('1 0\n0\n')
    subprocess.run([str(exe),'tiny.cnf','tiny.drat'],check=True)
    Path('bad.cnf').write_text('p cnf 2 1\n1 2 0\n')
    Path('truncated.drat').write_text('1 0\n')
    for f,g in [('bad.cnf','tiny.drat'),('tiny.cnf','truncated.drat')]:
        assert subprocess.run([str(exe),f,g],capture_output=True).returncode!=0
    t=time.monotonic();r=subprocess.run([str(exe),str(cnf),str(pr)],check=True);sec=time.monotonic()-t
    out=dict(status='PASS',bound=e['bound'],seconds=sec,cnf_sha256=e['sha256'],proof_sha256=hashlib.sha256(pr.read_bytes()).hexdigest(),negative_controls=2)
    Path(a.output).write_text(json.dumps(out));print(out,flush=True)
if __name__=='__main__':main()
