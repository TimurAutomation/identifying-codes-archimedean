"""4.6.12 tiling: square around each triangular-lattice edge; 12 vertices/cell.
Pilot exact lifted witness and periodic feasibility search, not proof of lower bound."""
import itertools as it, argparse,json,math,time,random
from functools import lru_cache
from pathlib import Path
from fractions import Fraction
def corners(t):
    i,j,s=t
    return ((i,j),(i+1,j),(i,j+1)) if not s else ((i+1,j+1),(i+1,j),(i,j+1))
def edges(t):
    i,j,s=t
    return [(i,j,d) for d in range(3)] if not s else [(i,j,0),(i+1,j,1),(i,j+1,2)]
def ends(e):
    i,j,d=e
    return tuple(sorted(p for k,p in enumerate(corners((i,j,0))) if k!=d))
def tri(e,s):
    i,j,d=e
    return (i,j,0) if not s else ((i,j,1),(i-1,j,1),(i,j-1,1))[d]
@lru_cache(None)
def N(v):
    i,j,d,s,k=v;e=v[:3];p=ends(e)[k];T=tri(e,s)
    other=[f for f in edges(T) if f!=e and p in ends(f)]
    assert len(other)==1
    f=other[0];return frozenset({v,(*e,s,1-k),(*e,1-s,k),(*f,s,ends(f).index(p))})
def verify_graph():
    def cycle(V):
        S=set(V);assert len(S)==len(V)
        assert all(len((N(v)-{v})&S)==2 for v in S)
        seen={V[0]};q=[V[0]]
        for v in q:
            for w in N(v)&S:
                if w not in seen:seen.add(w);q.append(w)
        assert seen==S
    for v in it.product(range(-1,2),range(-1,2),range(3),range(2),range(2)):
        assert len(N(v))==4 and all(v in N(w) for w in N(v))
    for d in range(3):cycle([(0,0,d,s,k) for s,k in it.product(range(2),repeat=2)])
    for s in range(2):cycle([(*e,s,k) for e in edges((0,0,s)) for k in range(2)])
    for p in [(0,0),(1,1)]:
        V=[(*e,s,ends(e).index(p)) for e in it.product(range(-2,3),range(-2,3),range(3)) if p in ends(e) for s in range(2)]
        assert len(V)==12;cycle(V)
    return 'degree3; square, hexagon, dodecagon cycles PASS'
def wrap(v,a,b,h):
    i,j,d,s,k=v;q,r=divmod(j,b);return ((i-q*h)%a,r,d,s,k)
def Vlist(a,b):return list(it.product(range(a),range(b),range(3),range(2),range(2)))
def rowsets(a,b,h):
    V=Vlist(a,b);idx={v:i for i,v in enumerate(V)};R=set()
    for v in V:
        nv=N(v)
        for r in [nv]+[nv^N(u) for u in set().union(*(N(w) for w in nv))-{v}]:
            R.add(frozenset(idx[wrap(x,a,b,h)] for x in r))
    return V,sorted(R,key=lambda r:(len(r),sorted(r)))
def verify(a,b,h,C):
    C=set(map(tuple,C));V=Vlist(a,b)
    assert C<=set(V)
    def sig(v):return {w for w in N(v) if wrap(w,a,b,h) in C}
    for v in V:
        sv=sig(v)
        if not sv:return False
        if any(sv==sig(w) for w in set().union(*(N(x) for x in N(v)))-{v}):return False
    return True
def solve(a,b,h,target,limit):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import lil_matrix
    V,R=rowsets(a,b,h);A=lil_matrix((len(R)+1,len(V)))
    for i,r in enumerate(R):
        for j in r:A[i,j]=1
    A[-1,:]=1
    z=milp(np.zeros(len(V)),integrality=np.ones(len(V)),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),[1]*len(R)+[target],[np.inf]*len(R)+[target]),options={'time_limit':limit})
    C=[v for v,x in zip(V,z.x) if x>.5] if z.x is not None else []
    good=bool(C) and len(C)==target and verify(a,b,h,C)
    return dict(a=a,b=b,h=h,target=target,status=int(z.status),verified=good,code=C if good else [])
def local(a,b,h,k,steps,seed):
    V,R=rowsets(a,b,h);n=len(V);rng=random.Random(seed);by=[[] for _ in V]
    for i,r in enumerate(R):
        for v in r:by[v].append(i)
    C=set(rng.sample(range(n),k));cnt=[len(r&C) for r in R];bad={i for i,x in enumerate(cnt) if not x};best=len(bad);w=set(C)
    for step in range(steps):
        if not bad:break
        r=rng.choice(tuple(sorted(bad)));add=rng.choice(sorted(R[r]))
        # sample 12 removal candidates; exact score change on touched constraints
        opts=rng.sample(sorted(C),min(12,len(C)));scores=[]
        for rem in opts:
            A=set(by[add]);B=set(by[rem]);delta=sum(cnt[i]==1 for i in B-A)-sum(cnt[i]==0 for i in A-B)
            scores.append((delta,rng.random(),rem))
        rem=min(scores)[2] if rng.random()>.08 else rng.choice(opts)
        C.remove(rem);C.add(add)
        for i in by[rem]:
            cnt[i]-=1
            if cnt[i]==0:bad.add(i)
        for i in by[add]:
            cnt[i]+=1
            if cnt[i]==1:bad.discard(i)
        if len(bad)<best:best=len(bad);w=set(C)
    code=[V[i] for i in sorted(w)]
    ok=verify(a,b,h,code)
    assert ok==(best==0)
    return dict(a=a,b=b,h=h,target=k,seed=seed,steps=steps,uncovered=best,verified=ok,code=code if ok else [])
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--output',required=True);ap.add_argument('--mode',choices=['milp','local'],default='local');ap.add_argument('--limit',type=float,default=2);ap.add_argument('--steps',type=int,default=6000);a=ap.parse_args()
    print(verify_graph(),flush=True)
    out=[]
    cases=[(5,1,h,26) for h in range(5)]+[(7,1,h,36) for h in range(7)]
    for x,y,h,k in cases:
        r=solve(x,y,h,k,a.limit) if a.mode=='milp' else local(x,y,h,k,a.steps,123+h)
        print({k:v for k,v in r.items() if k!='code'},flush=True);out.append(r)
        if r['verified'] and Fraction(k,12*x*y)==Fraction(3,7):break
    with Path(a.output).open('x') as f:json.dump(out,f,indent=2)
if __name__=='__main__':main()
