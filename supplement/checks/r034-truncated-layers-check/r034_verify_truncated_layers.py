"""Independent replay: threshold-layer cores from prior verified encodings.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Check additive global threshold-frequency lower bound
optima-side-effects: own-state
"""
import argparse,hashlib,json,subprocess,time
from pathlib import Path
from fractions import Fraction as F
from truncated_verify_patch import localrows

def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def cnf(f):
    with Path(f).open() as fp:
        p=next(fp).split();assert p[:2]==['p','cnf'];n,m=map(int,p[2:]);R=[]
        for line in fp:
            q=list(map(int,line.split()));assert q[-1]==0 and all(0<abs(v)<=n for v in q[:-1]);R.append(tuple(sorted(q[:-1])))
    assert len(R)==m
    return n,set(R)

def check(z,all_sources,U,old,root):
    # A previous exact encoding audit proves each local clause necessary
    # below its corresponding cutoff, for identical residual functional.
    c=all_sources[0][0];S=list(map(tuple,c['sites']));P=list(map(tuple,c['patch']))
    assert len(P)==25 and len(P)==len(set(P));ix={v:i+1 for i,v in enumerate(S)}
    V=[[(x+a,y+b,*s) for a,b,*s in U] for x,y in P]
    assert sorted(set().union(*map(set,V)))==S
    original={tuple(i+1 for i in range(len(S)) if row>>i&1) for row in localrows(S)}
    def lift(cl,j):return tuple(sorted(ix[V[j][abs(v)-1]]*(1 if v>0 else -1) for v in cl))
    for case,audit,rows in all_sources:
        assert case['patch']==c['patch'] and case['sites']==c['sites']
        assert case['status']=='UNSAT_UNCHECKED' and audit['status']=='ENCODING_PASS'
        assert audit['bound']==case['bound'] and audit['sha256']==case['sha256']
        assert audit['local_clauses']==len(case['local_clauses']) and case['tail']>=case['cut']
        # Rebuild the entire previously independently checked CNF exactly.
        assert rows==original|{lift(cl,j) for cl in case['local_clauses'] for j in range(len(P))}
    assert old['status']=='PASS' and old['cnf_sha256']==c['sha256'] and old['bound']==c['bound']
    assert z['grid']=='truncated';out=[]
    for q in z['results']:
        assert q['kind']=='core' and q['at_least']==1
        ids=q['indices'];assert ids and len(ids)==len(set(ids)) and all(0<=i<len(P) for i in ids)
        t=q['cut'];assert type(t)==int and 0<t<=c['cut']
        clauses={tuple(cl) for k,_,_ in all_sources if k['cut']>=t for cl in k['local_clauses']}
        assert len(clauses)==q['local_count'] and clauses
        expected=original|{lift(cl,j) for cl in clauses for j in ids}
        f=root/q['cnf'];assert digest(f)==q['sha256']
        n,actual=cnf(f);assert n==len(S)==q['vars'] and len(actual)==q['clauses'] and expected==actual
        assert F(q['ratio'])==F(1,len(ids))
        out.append((t,F(1,len(ids)),f))
    return out

def main():
    p=argparse.ArgumentParser()
    for x in ('layers','cluster','source','old-rup','output'):p.add_argument('--'+x,required=True)
    p.add_argument('--inputs',nargs='+',required=True);a=p.parse_args();assert len(a.inputs)==6
    root=Path(a.layers).parent;z=read(a.layers);U=list(map(tuple,read(a.cluster)['sites']))
    sources=[]
    for file,af in zip(a.inputs[::2],a.inputs[1::2]):
        c=read(file);f=Path(file).parent/c['cnf'];assert digest(f)==c['sha256'];n,R=cnf(f);assert n==c['vars'];sources.append((c,read(af),R))
    old=read(a.old_rup);checks=check(z,sources,U,old,root)
    import copy
    for field,value in [('indices',[]),('cut',sources[0][0]['cut']+1),('ratio','1/1')]:
        bad=copy.deepcopy(z);bad['results'][0][field]=value
        try:check(bad,sources,U,old,root)
        except AssertionError:pass
        else:raise AssertionError('mutation accepted '+field)
    exe=Path('layer-rup.exe').resolve();subprocess.run(['rustc','--edition=2021','-C','opt-level=3','r025_rup.rs','-o',str(exe)],check=True)
    Path('tiny.cnf').write_text('p cnf 2 4\n1 2 0\n-1 2 0\n1 -2 0\n-1 -2 0\n')
    Path('tiny.drat').write_text('1 0\n0\n');subprocess.run([str(exe),'tiny.cnf','tiny.drat'],check=True)
    Path('bad.cnf').write_text('p cnf 2 1\n1 2 0\n');assert subprocess.run([str(exe),'bad.cnf','tiny.drat'],capture_output=True).returncode!=0
    Path('truncated.drat').write_text('1 0\n');assert subprocess.run([str(exe),'tiny.cnf','truncated.drat'],capture_output=True).returncode!=0
    def lin(p):p=Path(p).resolve();return '/mnt/'+p.drive[0].lower()+'/'+p.as_posix()[3:]
    verified=[]
    for t,ratio,f in checks:
        stem=f'layer-proof-{t}'
        r=read(stem+'.json');assert r['status']=='UNSAT_UNCHECKED'
        sec=time.monotonic();rr=subprocess.run([str(exe),str(f),r['proof']],capture_output=True,text=True)
        print(rr.stdout,rr.stderr,flush=True);assert rr.returncode==0 and 'PASS RUP' in rr.stdout
        verified.append(dict(cut=t,ratio=str(ratio),cnf_sha256=digest(f),proof_sha256=digest(r['proof']),proof_lines=r['proof_lines'],replay_seconds=time.monotonic()-sec))
    # Top threshold already fully proved in R031; all lower layers use
    # their own valid tail probability. No addition of two full means.
    top=sources[0][0];pairs=[(top['cut'],F(1,len(top['patch'])))]+[(t,r) for t,r,_ in checks]
    last=0;charge=F(0)
    for t,r in sorted(pairs):
        charge+=(t-last)*max(v for u,v in pairs if u>=t);last=t
    src=read(a.source);cl=read(a.cluster);den=cl['scale']*4*src['certificate']['K']*src['dual']['D'];base=F(cl['bound'])
    assert base+F(top['cut'],len(top['patch'])*den)==F(old['bound'])
    bound=base+charge/den;assert bound>F(old['bound'])
    out=dict(status='PASS',bound=str(bound),previous=old['bound'],charge=str(charge),old_charge=str(F(top['cut'],len(top['patch']))),den=den,base=str(base),verified=verified,negative_controls=5)
    print(out,flush=True);Path(a.output).write_text(json.dumps(out))
if __name__=='__main__':main()
