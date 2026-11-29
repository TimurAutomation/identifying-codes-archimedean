"""Source-backed snub-square graph: square grid plus alternating diagonals.
Screen next open grid, never mix its density with 4.6.12."""
import argparse,json,tarfile,re,itertools as I
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
@lru_cache(None)
def N(v):
    x,y=v
    return frozenset([v,(x+1,y),(x-1,y),(x,y+1),(x,y-1),(x+(1 if y%2==0 else -1),y+(1 if x%2==0 else -1))])
def wrap(v,a,b,h):
    x,y=v;q,r=divmod(y,2*b);return ((x-2*h*q)%(2*a),r)
def V(a,b):return list(I.product(range(2*a),range(2*b)))
def rows(a,b,h):
    vs=V(a,b);idx={v:i for i,v in enumerate(vs)};R=set()
    for v in vs:
        nv=N(v)
        for r in [nv]+[nv^N(w) for w in set().union(*(N(x) for x in nv))-{v}]:
            R.add(frozenset(idx[wrap(x,a,b,h)] for x in r))
    return vs,sorted(R,key=lambda r:(len(r),sorted(r)))
def verify(a,b,h,C):
    C=set(map(tuple,C));assert C<=set(V(a,b))
    def sig(v):return {w for w in N(v) if wrap(w,a,b,h) in C}
    return all(sig(v) and all(sig(v)!=sig(w) for w in set().union(*(N(x) for x in N(v)))-{v}) for v in V(a,b))
def seed():
    with tarfile.open('paper-v4-source.tar.gz') as t:a=t.extractfile('idc-arch-v2.tex').read().decode().splitlines()
    l=a[5123:5740];P={};E=set()
    for line in l:
        m=re.match(r'\\fill(\[white\])?\s*\((-?\d+),(-?\d+)\) circle',line)
        if m:P[tuple(map(int,m.group(2,3)))]=not bool(m[1])
        m=re.match(r'\\draw \((-?\d+),(-?\d+)\)--\((-?\d+),(-?\d+)\);',line)
        if m:
            x,y,u,v=map(int,m.groups());E.add(frozenset([(x,y),(u,v)]))
    assert P and E
    # Exact comparison to every edge drawn inside the rectangular source support.
    assert E=={frozenset([v,w]) for v in P for w in N(v)-{v} if w in P}
    for v in P:assert len(N(v))==6 and all(v in N(w) for w in N(v))
    matches=[]
    for x in range(1,15):
        if 14%x:continue
        y=14//x
        for h in range(x):
            z={}
            for v,c in P.items():
                w=wrap(v,x,y,h)
                if w in z and z[w]!=c:break
                z[w]=c
            else:
                C=[v for v,c in z.items() if c]
                if len(z)==56 and len(C)==18 and verify(x,y,h,C):matches.append(dict(a=x,b=y,h=h,code=sorted(C)))
    assert matches
    d=matches[0];d.update(source_vertices=len(P),source_edges=len(E),matches=len(matches),density='9/28')
    assert not verify(d['a'],d['b'],d['h'],d['code'][:-1])
    return d
def trial(a,b,h,k,seconds):
    import numpy as np
    from scipy.optimize import milp,Bounds,LinearConstraint
    from scipy.sparse import lil_matrix
    V,R=rows(a,b,h);n=len(V);A=lil_matrix((len(R)+1,n))
    for i,r in enumerate(R):
        for j in r:A[i,j]=1
    A[-1,:]=1
    z=milp(np.zeros(n),integrality=np.ones(n),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),[1]*len(R)+[k],[np.inf]*len(R)+[k]),options={'time_limit':seconds})
    C=[v for v,x in zip(V,z.x) if x>.5] if z.x is not None else []
    ok=bool(C) and len(C)==k and verify(a,b,h,C)
    return dict(a=a,b=b,h=h,k=k,vertices=n,density=str(F(k,n)),status=int(z.status),verified=ok,code=C if ok else [])
def main():
    p=argparse.ArgumentParser();p.add_argument('--output',required=True);p.add_argument('--seconds',type=float,default=1);a=p.parse_args()
    d=seed();print({k:v for k,v in d.items() if k!='code'},flush=True);out=[]
    for n in [4,5,6,7,8,9,10]:
        k=(9*n-1)//7
        if F(k,4*n)<F(2,7):continue
        # one compact rectangle and one skew per area, no exhaustiveness claim.
        x=max(i for i in range(1,int(n**.5)+1) if n%i==0);y=n//x
        for aa,bb,h in [(x,y,0),(n,1,2%n)]:
            r=trial(aa,bb,h,k,a.seconds);out.append(r);print({k:v for k,v in r.items() if k!='code'},flush=True)
            if r['verified']:break
        if out[-1]['verified']:break
    with Path(a.output).open('x') as f:json.dump(dict(baseline=d,trials=out),f,indent=2)
if __name__=='__main__':main()
