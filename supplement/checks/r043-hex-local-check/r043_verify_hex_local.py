"""Independent reconstruction of original local rows and exact RUP proof replay.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Certify the finite fixed-exterior Hexagonal obstruction for every phase
optima-side-effects: own-state
"""
import argparse,json,sys,zipfile,itertools as I,subprocess,hashlib
from pathlib import Path
from r016_verify_skew import hn as N

def main():
    p=argparse.ArgumentParser()
    for x in ('archive','receipt','solver-dir','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();sys.path.insert(0,a.solver_dir)
    from pysat.card import CardEnc,EncType
    with zipfile.ZipFile(a.archive) as z:word=json.loads(z.read(next(x for x in z.namelist() if x.endswith('IC-hex-overlap-LP-20261102/upper.json'))))['word']
    selected=lambda v:bool(word[(2*v[0]-10*v[1]+v[2])%126])
    R0=Path(a.receipt);audit=json.loads((R0/'audit.json').read_text())
    assert audit['grid']=='hex' and audit['side']==5 and audit['status_counts']=={'UNKNOWN':0,'UNSAT_UNCHECKED':63,'WITNESS':0}
    assert {tuple(r['phase']) for r in audit['results']}=={(x,0) for x in range(63)}
    exe=Path('rup-check.exe').resolve();subprocess.run(['rustc','--edition=2021','-C','opt-level=3','r032_rup_root.rs','-o',str(exe)],check=True)
    # The proof system is RUP, not general DRAT. Validate original rows
    # independently by examining every pair of relevant centers within distance2.
    out=[]
    for r in audit['results']:
        x,y=r['phase'];V=list(I.product(range(x,x+5),range(y,y+5),range(2)));ix={v:i+1 for i,v in enumerate(V)}
        P=set(V);A={v for v in P for v in N(v)};B=A|{w for v in A for u in N(v) for w in N(u)};H={v:N(v) for v in B}
        rows=set()
        def add(S):
            if S&P and not any(selected(u) for u in S-P):rows.add(tuple(sorted(ix[u] for u in S&P)))
        for v in A:add(H[v])
        for v in A:
            for w in B:
                if w!=v and H[v]&H[w]:add(H[v]^H[w])
        assert len(rows)==r['rows'] and sum(selected(v) for v in V)==r['old']
        z=json.loads((R0/f'audit-{x}-{y}.json').read_text());C=z['clauses'];proof=z['proof']
        assert len(proof)==r['proof_lines'] and set(map(tuple,C[:len(rows)]))==rows
        # Standard sequential-counter encoding of the at-most bound;
        # compare complete exact clause sequence, not a claimed solver status.
        assert C[len(rows):]==CardEnc.atmost(list(range(1,51)),bound=r['old']-1,encoding=EncType.seqcounter).clauses
        top=max(abs(i) for c in C for i in c);Path('check.cnf').write_text(f'p cnf {top} {len(C)}\n'+'\n'.join(' '.join(map(str,c))+' 0' for c in C)+'\n')
        Path('check.drat').write_text('\n'.join(proof)+'\n')
        q=subprocess.run([str(exe),'check.cnf','check.drat'],capture_output=True,text=True)
        assert q.returncode==0,(x,q.stderr)
        out.append(dict(phase=x,proof_lines=len(proof),check=q.stdout.strip(),rows=len(rows)))
    # Corrupt proof and ensure checker rejects missing empty conclusion.
    Path('check.drat').write_text('\n'.join(proof[:-1])+'\n')
    assert subprocess.run([str(exe),'check.cnf','check.drat'],capture_output=True).returncode!=0
    result=dict(status='PASS',phases=len(out),proof_lines=sum(r['proof_lines'] for r in out),negative_controls=1,scope='fixed exterior 5x5 cell patches only',results=out)
    Path(a.output).write_text(json.dumps(result));print({k:v for k,v in result.items() if k!='results'},flush=True)
if __name__=='__main__':main()
