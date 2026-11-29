"""Standalone stdlib certificate checker for the 5/14 bound.
No imports from discovery scripts, no solver, no NumPy, no floating arithmetic.
"""
import itertools as I, json, argparse
from fractions import Fraction
from pathlib import Path
from functools import lru_cache

# Explicit graph offsets: independent of geometric shared-edge generator.
OFF=(
((0,0,0,1),(0,0,0,2),(-1,0,1,1),(0,-1,1,2)),
((0,0,0,0),(0,0,0,2),(0,-1,1,0),(0,0,1,1)),
((0,0,0,0),(0,0,0,1),(-1,0,1,0),(0,0,1,2)),
((0,0,1,1),(0,0,1,2),(0,1,0,1),(1,0,0,2)),
((0,0,1,0),(0,0,1,2),(0,0,0,1),(1,0,0,0)),
((0,0,1,0),(0,0,1,1),(0,0,0,2),(0,1,0,0)))
@lru_cache(None)
def N(v):
    i,j,s,k=v
    return {v}|{(i+a,j+b,t,l) for a,b,t,l in OFF[3*s+k]}
def star(t):
    i,j,s=t
    sign=1 if s else -1
    return [t,(i,j,1-s),(i+sign,j,1-s),(i,j+sign,1-s)]
def constraints(T):
    order=sorted(T);V=[(*t,k) for t in order for k in range(3)];S=set(V);ix={v:i for i,v in enumerate(V)}
    # Only necessary constraints; include all those contained in the patch
    # among centers in [-3,3]^2. Extra constraints aren't required.
    rows=set()
    for v in I.product(range(-3,4),range(-3,4),range(2),range(3)):
        nv=N(v)
        if nv<=S:rows.add(frozenset(nv))
        for u in set().union(*(N(w) for w in nv))-{v}:
            r=nv^N(u)
            if r<=S:rows.add(frozenset(r))
    assert all(rows)
    masks=[sum(1<<ix[v] for v in r) for r in rows]
    return order,masks
def decode(x,order,T):
    return tuple((x>>(3*order.index(t)))&7 for t in T)
def table(T):
    order,masks=constraints(T)
    good=[x for x in range(1<<(3*len(T))) if all(x&r for r in masks)]
    return order,good
def check(data):
    D=data['denominator'];a=data['coeff']
    assert type(D)==int and D>0 and D%6==0 and all(type(v)==int for v in a)
    P=[]
    for s in range(2):
        T=star((0,0,s));order,good=table(T)
        P.append(sorted(decode(x,order,T) for x in good))
    n0,n1=map(len,P);n=n0+n1
    assert (n0,n1)==(3240,3240) and len(a)==2+3*n
    f=lambda d,s,j:a[2+d*n+(n0 if s else 0)+j]
    for s,ps in enumerate(P):
        for j,p in enumerate(ps):
            if a[s]-sum(f(d,s,j) for d in range(3))>p[0].bit_count()*(D//6):
                raise ValueError('star inequality violated')
    maps=[{p:j for j,p in enumerate(ps)} for ps in P];S=star((0,0,0));counts=[]
    for d,t in enumerate(S[1:]):
        T=star(t);U=list(set(S+T));assert len(U)==6
        order,good=table(U);counts.append(len(good))
        for x in good:
            i=maps[0][decode(x,order,S)];j=maps[1][decode(x,order,T)]
            if f(d,0,i)+f(d,1,j)>0:raise ValueError('edge inequality violated')
    assert counts==[165648]*3
    return {'star_patterns':n,'compatible_pairs':sum(counts),'bound':str(Fraction(a[0]+a[1],D))}
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('certificate');p.add_argument('--negative',action='store_true');args=p.parse_args()
    data=json.loads(Path(args.certificate).read_text());print(check(data))
    if args.negative:
        broken=dict(data,coeff=data['coeff'].copy());broken['coeff'][0]+=10000
        try:check(broken)
        except ValueError:print('PASS broken star rejected')
        else:raise AssertionError('accepted broken star')
        # Raise one entire directional potential, then lower its alpha
        # only if necessary; this forces a violated edge but no violated star.
        broken=dict(data,coeff=data['coeff'].copy());n=6480
        for i in range(n):broken['coeff'][2+i]+=10000
        try:check(broken)
        except ValueError as e:assert str(e)=='edge inequality violated';print('PASS broken edge rejected')
        else:raise AssertionError('accepted broken edge')
