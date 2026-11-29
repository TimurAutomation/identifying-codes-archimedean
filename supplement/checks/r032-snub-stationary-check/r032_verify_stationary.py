"""Independent scalar exact audit of the fractional local discharging barrier.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Verify selected original masks and every relative overlap
optima-side-effects: own-state
"""
import argparse, json,itertools as I,copy
from pathlib import Path
from fractions import Fraction as F
from collections import defaultdict
from snub_verify_ball import N,apply,verify

def geometry(z,r):
    V=sorted(set().union(*(N(v) for v in N((0,0)))))
    assert V==list(map(tuple,z['V'])) and verify(z)==F(636363,2000000)
    U=sorted(set(V)|{apply(v,r['frame']) for v in V})
    assert U==list(map(tuple,r['sites']))
    ix={v:i for i,v in enumerate(U)};S=set(U);rows=set()
    for v in set().union(*(N(w) for w in S)):
        n=N(v)
        for row in [n]+[n^N(w) for w in set().union(*(N(q) for q in n))-{v}]:
            if row<=S:rows.add(sum(1<<ix[u] for u in row))
    c=z['certificate'];d=r['certificate'];K=c['K'];scale=d['scale']
    tables=[dict(w) for w in c['potential']]
    edges=[(e,dict(e['weights'])) for e in d['edges']]
    def mask(w,P):
        return sum(((w>>ix[tuple(v)])&1)<<i for i,v in enumerate(P))
    def charge(w):
        assert type(w)==int and 0<=w<1<<len(U) and all(w&q for q in rows)
        total=0
        for g in [((1,0,0,1),(0,0)),r['frame']]:
            h=K*((w>>ix[apply((0,0),g)])&1)-c['alpha']
            for group,t in zip(z['groups'],tables):
                for q in group:
                    h+=t.get(mask(w,[apply(v,g) for v in q['Y']]),0)-t.get(mask(w,[apply(v,g) for v in q['X']]),0)
            assert h>=0
            total+=h*scale
        for e,t in edges:total+=t.get(mask(w,e['X']),0)-t.get(mask(w,e['Y']),0)
        total-=d['alpha'];assert total>=0
        return total
    # Independent enumeration of all orthogonal integer matrices and bounded
    # translations from bounding boxes (no discovery's pair-derived list).
    Ms=[(a,0,0,b) for a,b in I.product([-1,1],repeat=2)]+[(0,a,b,0) for a,b in I.product([-1,1],repeat=2)]
    R=max(abs(q) for v in U for q in v)*2
    E=[]
    for M in Ms:
        for x,y in I.product(range(-R,R+1),repeat=2):
            g=(M,(x,y))
            if not all({apply(u,g) for u in N(v)}==N(apply(v,g)) for v in I.product(range(2),repeat=2)):continue
            P=sorted(S&{apply(u,g) for u in U})
            if not P:continue
            rev={apply(u,g):u for u in U};Q=[rev[v] for v in P]
            if P!=Q:E.append((P,Q))
    return U,E,mask,charge,2*K*scale

def check(z,r,a):
    U,E,mask,charge,K=geometry(z,r)
    assert U==list(map(tuple,a['sites']))
    # Both directions checked (self-inverse frames count once).
    rec=next(x for x in a['results'] if x['status']=='EXACT_LOCAL_STATIONARY')
    W=[(w,F(v)) for w,v in rec['weights']]
    assert len(W)==len({w for w,v in W}) and all(v>0 for w,v in W) and sum(v for w,v in W)==1
    h=sum(v*charge(w) for w,v in W)
    assert h==F(rec['expected_charge']) and F(r['bound'])+h/K==F(rec['template_ceiling'])==F(7,22)
    for P,Q in E:
        d=defaultdict(F)
        for w,v in W:d[mask(w,P)]+=v;d[mask(w,Q)]-=v
        assert not any(d.values()),'marginal mismatch'
    return dict(status='EXACT_TEMPLATE_CEILING',density=str(F(7,22)),support=len(W),directed_overlaps=len(E),expected_charge=str(h),negative_controls=2)
def main():
    p=argparse.ArgumentParser()
    for x in ('source','prior','input','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();z,r,v=[json.loads(Path(x).read_text()) for x in (a.source,a.prior,a.input)]
    q=check(z,r,v)
    for kind in ('weight','mask'):
        bad=copy.deepcopy(v);rec=next(x for x in bad['results'] if x['status']=='EXACT_LOCAL_STATIONARY')
        if kind=='weight':rec['weights'][0][1]=str(F(rec['weights'][0][1])+1)
        else:rec['weights'][0][0]=0
        try:check(z,r,bad)
        except (AssertionError,ValueError):pass
        else:raise AssertionError('mutation accepted')
    print(q,flush=True);Path(a.output).write_text(json.dumps(q))
if __name__=='__main__':main()
