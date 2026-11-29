"""Rhombitrihexagonal (3.4.6.4) identifying codes; finite certificates."""
import itertools as it
from functools import lru_cache
import argparse,json
from pathlib import Path
def corners(t):
    i,j,s=t
    return ((i,j),(i+1,j),(i,j+1)) if s==0 else ((i+1,j+1),(i+1,j),(i,j+1))
@lru_cache(None)
def closed(v):
    i,j,s,k=v;t=v[:3];cs=corners(t);p=cs[k]
    out={(i,j,s,l) for l in range(3)}
    for a,b,r in it.product(range(i-1,i+2),range(j-1,j+2),range(2)):
        tt=(a,b,r);ds=corners(tt)
        if tt!=t and p in ds and len(set(cs)&set(ds))==2:out.add((*tt,ds.index(p)))
    assert len(out)==5
    return frozenset(out)
def vs(a,b):return list(it.product(range(a),range(b),range(2),range(3)))
def wrap(v,a,b):return (v[0]%a,v[1]%b,*v[2:])
def rawrows(v):
    nv=closed(v)
    return [nv]+[nv^closed(u) for u in set.union(*(set(closed(w)) for w in nv))-{v}]
# Independent explicit adjacency rather than recomputing shared triangular edges.
OFF={
(0,0):[(-1,0,1,1),(0,-1,1,2),(0,0,0,1),(0,0,0,2)],
(0,1):[(0,-1,1,0),(0,0,0,0),(0,0,0,2),(0,0,1,1)],
(0,2):[(-1,0,1,0),(0,0,0,0),(0,0,0,1),(0,0,1,2)],
(1,0):[(0,0,1,1),(0,0,1,2),(0,1,0,1),(1,0,0,2)],
(1,1):[(0,0,0,1),(0,0,1,0),(0,0,1,2),(1,0,0,0)],
(1,2):[(0,0,0,2),(0,0,1,0),(0,0,1,1),(0,1,0,0)]}
def independent_closed(v):
    i,j,s,k=v
    return {v}|{(i+di,j+dj,t,l) for di,dj,t,l in OFF[s,k]}
def verify(a,b,C):
    C=set(map(tuple,C))
    assert C<=set(vs(a,b))
    sig=lambda v:{x for x in independent_closed(v) if wrap(x,a,b) in C}
    for v in vs(a,b):
        sv=sig(v)
        if not sv:return False
        for i,j in it.product(range(v[0]-4,v[0]+5),range(v[1]-4,v[1]+5)):
            for s,k in it.product(range(2),range(3)):
                u=(i,j,s,k)
                if u!=v and sig(u)==sv:return False
    return True
def graph():
    rows=set()
    for v in vs(1,1):
        for row in rawrows(v):
            j0=min(x[1] for x in row);masks=[0]*3
            for i,j,s,k in row:masks[j-j0]|=1<<(s*3+k)
            rows.add(tuple(masks))
    byspan=[[r for r in sorted(rows) if max(i for i,m in enumerate(r) if m)==span] for span in range(3)]
    M=[a for a in range(64) if all(a&r[0] for r in byspan[0])]
    S=[(a,b) for a,b in it.product(M,repeat=2) if all((a&r[0])|(b&r[1]) for r in byspan[1])]
    ix={s:i for i,s in enumerate(S)};E=[]
    for i,(a,b) in enumerate(S):
        for c in M:
            if (b,c) in ix and all((a&r[0])|(b&r[1])|(c&r[2]) for r in byspan[2]):E.append((i,ix[b,c],3*c.bit_count()-7))
    return rows,S,E
def potential(S,E):
    p=[0]*len(S)
    for k in range(len(S)):
        change=False
        for i,j,w in E:
            if p[j]>p[i]+w:p[j]=p[i]+w;change=True
        if not change:return p,k+1
    raise ValueError("negative cycle possible")
def check(S,E,p):return len(p)==len(S) and all(p[j]<=p[i]+w for i,j,w in E)
def solve(a,b,limit):
    import numpy as np
    from scipy.optimize import milp,LinearConstraint,Bounds
    from scipy.sparse import lil_matrix
    V=vs(a,b);ix={v:i for i,v in enumerate(V)}
    rows=sorted({frozenset(wrap(x,a,b) for x in row) for v in V for row in rawrows(v)},key=lambda r:(len(r),sorted(r)))
    A=lil_matrix((len(rows),len(V)))
    for i,row in enumerate(rows):
        for v in row:A[i,ix[v]]=1
    r=milp(np.ones(len(V)),integrality=np.ones(len(V)),bounds=Bounds(0,1),constraints=LinearConstraint(A.tocsr(),1,np.inf),options={"time_limit":limit})
    C=[v for v,x in zip(V,r.x) if x>.5] if r.x is not None else []
    valid=verify(a,b,C)
    return dict(a=a,b=b,n=len(V),rows=len(rows),status=r.message,dual_bound=getattr(r,"mip_dual_bound",None),k=len(C) if valid else None,verified=valid,code=C if valid else [])
BASE=[[0,0,0,1],[0,0,1,0],[0,1,0,1],[0,1,1,1],[0,2,0,0],[0,2,1,2],[0,3,0,0],[0,3,0,2],[0,3,1,2],[0,4,0,2],[0,4,1,0],[1,0,0,1],[1,0,1,0],[1,1,0,1],[1,1,1,1],[1,2,0,0],[1,2,1,1],[1,2,1,2],[1,3,0,0],[1,3,1,2],[1,4,0,2],[1,4,1,0]]
WITNESS=[(0,0,0,1),(0,0,1,0),(0,1,0,0),(0,1,0,2),(0,1,1,0),(0,2,0,2),(0,2,1,0)]
def main():
    a=argparse.ArgumentParser();a.add_argument("--output",required=True);a.add_argument("--sizes",nargs="*");a.add_argument("--limit",type=float,default=3);args=a.parse_args()
    for v in vs(2,3):
        assert closed(v)==independent_closed(v)
        assert all(v in independent_closed(u) for u in closed(v))
    if args.sizes:
        result=[solve(*map(int,s.split("x")),args.limit) for s in args.sizes]
    else:
        rows,S,E=graph();p,rounds=potential(S,E);assert check(S,E,p)
        bad=p.copy();i,j,w=next((i,j,w) for i,j,w in E if i!=j);bad[j]=p[i]+w+1;assert not check(S,E,bad)
        assert len(BASE)==22 and verify(2,5,BASE) and not verify(2,5,BASE[:-1])
        assert len(WITNESS)==7 and verify(1,3,WITNESS) and not verify(1,3,WITNESS[:-1])
        result=dict(rows=len(rows),states=len(S),edges=len(E),rounds=rounds,potential_min=min(p),potential_max=max(p),states_potential=[[*s,x] for s,x in zip(S,p)],witness=WITNESS,baseline=BASE,density="7/18")
        print({k:v for k,v in result.items() if k not in ("states_potential","baseline")})
    with Path(args.output).open("x",encoding="utf-8") as f:json.dump(result,f,indent=2)
if __name__=="__main__":main()
