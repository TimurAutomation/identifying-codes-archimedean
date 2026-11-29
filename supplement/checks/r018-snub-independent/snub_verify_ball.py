"""Independent exact checker for snub-square frame inequalities.
Construct adjacency by placing diagonals in alternating squares, rather than
the vertex-neighbor formula. No optimization or discovery import."""
import argparse,json,itertools as I
from pathlib import Path
from fractions import Fraction as F
from functools import lru_cache
@lru_cache(None)
def N(v):
    x,y=v;S={v,(x+1,y),(x-1,y),(x,y+1),(x,y-1)}
    for a,b in I.product([x-1,x],[y-1,y]):
        if (a+b)%2:continue
        u,w=((a,b),(a+1,b+1)) if b%2==0 else ((a,b+1),(a+1,b))
        if v==u:S.add(w)
        if v==w:S.add(u)
    assert len(S)==6
    return S
def apply(v,g):
    (a,b,c,d),(x,y)=g;u,w=v
    return (a*u+b*w+x,c*u+d*w+y)
def verify(z,mutate=False):
    import numpy as np
    V=sorted(set().union(*(N(w) for w in N((0,0)))));ix={v:i for i,v in enumerate(V)}
    assert z['V']==[list(v) for v in V] and len(V)==17
    S=set(V);R=set()
    for v in set().union(*(N(w) for w in S)):
        n=N(v)
        for r in [n]+[n^N(w) for w in set().union(*(N(x) for x in n))-{v}]:
            if r<=S:R.add(sum(1<<ix[w] for w in r))
    assert sorted(R)==z['rows']
    A=np.arange(1<<len(V),dtype=np.uint32)
    for r in R:A=A[(A&r)!=0]
    assert len(A)==z['masks']==101217
    c=z['certificate'];K=c['K'];alpha=c['alpha'];assert type(K)==type(alpha)==int and 0<K<=10**12
    # Exactly 8 affine frames mod the 2Z^2 translations, two per parity.
    M=[(a,0,0,b) for a,b in I.product([-1,1],repeat=2)]+[(0,a,b,0) for a,b in I.product([-1,1],repeat=2)]
    G=[]
    for g in I.product(M,I.product(range(2),repeat=2)):
        if all({apply(w,g) for w in N(v)}==N(apply(v,g)) for v in I.product(range(2),repeat=2)):G.append(g)
    assert len(G)==8 and all(sum(g[1]==v for g in G)==2 for v in I.product(range(2),repeat=2))
    L=K*((A>>ix[(0,0)])&1).astype(np.int64)
    for Q,weights in zip(z['groups'],c['potential']):
        assert Q and len(Q)==2
        length=len(Q[0]['X']);p=np.zeros(1<<length,dtype=np.int64);seen=set()
        for j,v in weights:
            assert type(j)==type(v)==int and 0<=j<len(p) and j not in seen and abs(v)<=10**12;seen.add(j);p[j]=v
        def project(U):
            u=np.zeros(len(A),dtype=np.uint32)
            for i,v in enumerate(U):u|=((A>>ix[tuple(v)])&1)<<i
            return u
        for g in Q:
            H,t=g['g'];X=list(map(tuple,g['X']));Y=list(map(tuple,g['Y']))
            assert (tuple(H),tuple(v%2 for v in t)) in G and len(X)==len(Y)==length
            assert len(set(X))==len(X) and len(set(Y))==len(Y) and set(X)<=S and set(Y)<=S
            assert X==[apply(v,g['g']) for v in Y]
            L-=p[project(X)];L+=p[project(Y)]
    assert len(z['groups'])==len(c['potential'])
    lower=F(alpha,K);assert str(lower)==c['bound']
    assert int(L.min())==alpha
    if mutate:assert not np.any(L<alpha+1),'false stronger inequality'
    return lower
def main():
    p=argparse.ArgumentParser();p.add_argument('--input',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    z=json.loads(Path(a.input).read_text());bound=verify(z);assert bound>F(2,7)
    try:verify(z,True)
    except AssertionError:pass
    else:raise AssertionError('false stronger certificate accepted')
    print('PASS independent diagonal geometry, all 101217 masks, frame cancellation and false alpha rejected',bound,flush=True)
    with Path(a.output).open('x') as f:json.dump(dict(status='PASS',lower=str(bound),masks=z['masks'],mutation_rejected=True,frames_per_cell=8),f)
if __name__=='__main__':main()
