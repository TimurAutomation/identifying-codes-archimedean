"""Independent scalar original-geometry and rational marginal audit.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Exact proof-template ceiling, not a global code
optima-side-effects: own-state
"""
import argparse,json,zipfile,copy,itertools as I
from pathlib import Path
from fractions import Fraction as F
from collections import defaultdict
from r017_hex_prior_palette import F0,D,move,face,incident,ordered,rotate
from r028_verify_hex_witness import hood

def check(z,d):
    U=sorted({v for t in [(0,0),*D] for v in face(t)});S=set(U);ix={v:i for i,v in enumerate(U)}
    assert U==list(map(tuple,z['sites'])) and len(U)==24
    rows=set()
    for v in {a for u in U for a in hood(u)}:
        n=hood(v)
        if n<=S:rows.add(n)
        for w in {a for u in n for a in hood(u)}-{v}:
            r=n^hood(w)
            if r<=S:rows.add(r)
    R=[sum(1<<ix[v] for v in row) for row in rows];assert R and all(R)
    rots=[U]
    for _ in range(5):rots.append([rotate(v) for v in rots[-1]])
    b0=[v for v in U if move(v,(1,1)) in S]
    rule,phi,env,req=[{int(k):v for k,v in d[t].items()} for t in ('rule','phi','envelope','requests')]
    den=d['den'];assert den==66220
    def project(w,P):return sum(((w>>ix[v])&1)<<i for i,v in enumerate(P))
    def envelope(w):
        h=sum(rule.get(project(w,ordered(v,F0)),0)+den*(55*((w>>ix[v])&1)-23) for v in F0)
        e=-sum(rule.get(project(w,ordered(v,f)),0) for v in F0 for f in incident(v))
        assert e>=0
        pen=0
        for r in rots:
            # Reversal of the 16-bit boundary pattern in original coordinates.
            q=[r[ix[v]] for v in b0];rev=[r[ix[(1-x,-y)]] for x,y in b0]
            h+=phi.get(project(w,q),0)+req.get(project(w,r),0);pen+=env.get(project(w,rev),0)
        return max(3*(h-9240-pen)+e,0)
    rec=next(x for x in z['results'] if x['status']=='EXACT_LOCAL_STATIONARY')
    W=[(w,F(p),h) for w,p,h in rec['weights']]
    assert len(W)==len({w for w,p,h in W}) and sum(p for w,p,h in W)==1 and min(p for w,p,h in W)>0
    for w,p,h in W:
        assert type(w)==int and 0<=w<1<<24 and all(w&r for r in R)
        assert h==envelope(w)
    E=[]
    for dx,dy in I.product(range(-6,7),range(-3,4)):
        if (dx,dy)==(0,0) or (dx+dy)%2:continue
        P=[v for v in U if (v[0]-dx,v[1]-dy) in S]
        if P:E.append((P,[(x-dx,y-dy) for x,y in P]))
    assert len(E)==2*z['overlaps']==36
    for X,Y in E:
        h=defaultdict(F)
        for w,p,c in W:h[project(w,X)]+=p;h[project(w,Y)]-=p
        assert not any(h.values())
    mu=sum(p*c for w,p,c in W)
    dens=sum(p*sum((w>>ix[v])&1 for v in F0) for w,p,c in W)/6
    assert mu==F(rec['expected_charge'])
    assert F(18,43)+mu/(3*165*den*2)==F(rec['template_ceiling'])
    assert dens==F(rec['density_template_ceiling'])
    return dict(status='PASS_EXACT_LOCAL_STATIONARY',support=len(W),directed_overlaps=len(E),original_rows=len(R),envelope_ceiling=rec['template_ceiling'],actual_occupancy_template_ceiling=str(dens),negative_controls=3)
def main():
    p=argparse.ArgumentParser()
    for x in ('archive','input','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();z=json.loads(Path(a.input).read_text())
    with zipfile.ZipFile(a.archive) as f:d=json.loads(f.read(next(n for n in f.namelist() if n.endswith('/equality/dual18.json'))))
    r=check(z,d)
    for i in range(3):
        bad=copy.deepcopy(z);rec=next(x for x in bad['results'] if x['status']=='EXACT_LOCAL_STATIONARY')
        rec['weights'][0][i]=[0,'2',rec['weights'][0][2]+1][i]
        try:check(bad,d)
        except (AssertionError,ValueError):pass
        else:raise AssertionError('bad witness accepted')
    print(r,flush=True);Path(a.output).write_text(json.dumps(r))
if __name__=='__main__':main()
