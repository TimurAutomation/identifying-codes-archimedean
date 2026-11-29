"""Bridge exact Lean certificate data to the incidence graph independently.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Verify all finite mask/projection data against the actual geometric graph
optima-side-effects: own-state
"""
import argparse,itertools as I,json,re,copy
from functools import lru_cache
from pathlib import Path
from fractions import Fraction as F
def corners(t):
    x,y,s=t
    if s==0:return ((x,y),(x+1,y),(x,y+1))
    return ((x+1,y+1),(x+1,y),(x,y+1))
@lru_cache(None)
def N(v):
    t=v[:3];p=corners(t)[v[3]]
    H={(*t,k) for k in range(3)}
    for x,y,s in I.product(range(v[0]-1,v[0]+2),range(v[1]-1,v[1]+2),range(2)):
        u=(x,y,s);C=corners(u)
        if u!=t and p in C and len(set(C)&set(corners(t)))==2:H.add((*u,C.index(p)))
    assert len(H)==5
    return frozenset(H)
def star(t):
    # The star's order is not arbitrary: same cell, x neighbor, y neighbor.
    x,y,s=t;T={u[:3] for k in range(3) for u in N((*t,k))}-{t}
    sign=2*s-1;P=[t,(x,y,1-s),(x+sign,y,1-s),(x,y+sign,1-s)]
    assert set(P[1:])==T
    return P
def rows(P):
    V=[(*t,k) for t in P for k in range(3)];ix={v:i for i,v in enumerate(V)};S=set(V)
    C={u for v in S for u in N(v)};R={}
    for v in C:
        H=N(v)
        if H<=S:R[sum(1<<ix[x] for x in H)]=(v,None)
        for w in {u for x in H for u in N(x)}-{v}:
            X=H^N(w)
            if X<=S:
                assert X;R[sum(1<<ix[x] for x in X)]=(v,w)
    return R
def arr(text,name,nested):
    m=re.search(r'^def '+name+r'\s*:[^\n]*? := ([^\n]+)$',text,re.M);assert m
    return json.loads(m[1].replace('#[','['))
def decode(text):
    values=arr(text,'values',False)
    T=[]
    for j in range(6):
        m=re.search(r'^def tab'+str(j)+r' : String := "([A-Z]+)"$',text,re.M);assert m
        assert all(ord(c)-65<len(values) for c in m[1])
        T.append([values[ord(c)-65] for c in m[1]])
    assert all(len(t)==4096 for t in T)
    return dict(stars=arr(text,'starRows',True),edges=arr(text,'edgeRows',True),left=arr(text,'leftProj',True),right=arr(text,'rightProj',True),tabs=T)
def check(t,c):
    stars=[star((0,0,s)) for s in range(2)];maps=[];total=0
    for s,P in enumerate(stars):
        R=rows(P);assert set(t['stars'][s])==set(R) and len(t['stars'][s])==len(R)
        good=[w for w in range(4096) if all(w&x for x in R)]
        ps=sorted(tuple((w>>(3*j))&7 for j in range(4)) for w in good);assert len(ps)==3240
        maps.append({p:i for i,p in enumerate(ps)})
        for w in good:
            q=tuple((w>>(3*j))&7 for j in range(4));j=maps[s][q]
            for d in range(3):
                assert t['tabs'][3*s+d][w]==c['coeff'][2+d*6480+s*3240+j]
                total+=1
            assert 66-sum(t['tabs'][3*s+d][w] for d in range(3))<=60*(w&7).bit_count()
    S=stars[0];pairs=[]
    for d,b in enumerate(S[1:]):
        T=star(b);U=sorted(set(S+T));R=rows(U)
        assert len(U)==6 and set(R)==set(t['edges'][d]) and len(R)==len(t['edges'][d])
        assert t['left'][d]==[U.index(v) for v in S] and t['right'][d]==[U.index(v) for v in T]
        def project(w,P):return sum(((w>>(3*U.index(v)))&7)<<(3*j) for j,v in enumerate(P))
        n=0
        for w in range(1<<18):
            if all(w&r for r in R):
                p,q=project(w,S),project(w,T)
                assert all(p&x for x in t['stars'][0]) and all(q&x for x in t['stars'][1])
                assert t['tabs'][d][p]+t['tabs'][d+3][q]<=0
                n+=1
        assert n==165648;pairs.append(n)
    assert max(max(t) for t in t['tabs'])<=66 and c['denominator']==360 and c['coeff'][:2]==[66,66]
    return dict(star_rows=[len(x) for x in t['stars']],edge_rows=[len(x) for x in t['edges']],coefficient_links=total,compatible_pairs=sum(pairs))
def upper(w):
    a,b,h=w['a'],w['b'],w['h'];V=set(I.product(range(a),range(b),range(2),range(3)));C=set(map(tuple,w['code']))
    assert C<=V and len(C)==22 and len(V)==60
    def wrap(v):
        x,y,s,k=v;q,r=divmod(y,b);return ((x-q*h)%a,r,s,k)
    def sig(v):return {u for u in N(v) if wrap(u) in C}
    checked=0
    for v in V:
        s=sig(v);assert s
        for u in {y for x in N(v) for y in N(x)}-{v}:
            assert sig(u)!=s;checked+=1
    return checked
def main():
    p=argparse.ArgumentParser()
    for x in ('lean','certificate','witness','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();t=decode(Path(a.lean).read_text());c=json.loads(Path(a.certificate).read_text());w=json.loads(Path(a.witness).read_text())
    result=check(t,c);result['upper_pairs']=upper(w)
    for key in ('stars','left','tabs'):
        z=copy.deepcopy(t)
        if key=='stars':z[key][0][0]^=1
        elif key=='left':z[key][0][0]=z[key][0][1]
        else:
            i=next(w for w in range(4096) if all(w&r for r in z['stars'][0]));z[key][0][i]+=1
        try:check(z,c)
        except AssertionError:pass
        else:raise AssertionError('corrupt '+key+' accepted')
    result.update(status='PASS',negative_controls=3,bound='11/30');print(result,flush=True);Path(a.output).write_text(json.dumps(result))
if __name__=='__main__':main()
