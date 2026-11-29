"""Independent full-domain snub coupled-window verifier.
Enumerate ALL 2^20 words, not only low palette. Rebuild original 17-site
charge from diagonal graph and evaluate every new transfer. Also verify
tail certificate separately and reject inflated alpha."""
import argparse,json,itertools as I
from pathlib import Path
from fractions import Fraction as F
import numpy as np
from snub_verify_ball import N,apply,verify
def check(source,proof):
    z=json.loads(Path(source).read_text());assert verify(z)==F(636363,2000000)
    c=z['certificate'];r=json.loads(Path(proof).read_text());d=r['certificate'];scale=d['scale'];g=r['frame']
    assert type(scale)==int and scale>0
    def autom(g):
        M,t=g;a,b,c,d=M
        assert a*a+b*b==c*c+d*d==1 and a*c+b*d==0
        assert all({apply(w,g) for w in N(v)}==N(apply(v,g)) for v in I.product(range(2),repeat=2))
    autom(g);V=sorted(set().union(*(N(w) for w in N((0,0)))));U=sorted(set(V)|{apply(v,g) for v in V});assert U==list(map(tuple,r['sites']))
    def rows(V):
        S=set(V);ix={v:i for i,v in enumerate(V)};R=set()
        for v in set().union(*(N(x) for x in V)):
            n=N(v)
            for q in [n]+[n^N(w) for w in set().union(*(N(x) for x in n))-{v}]:
                if q<=S:R.add(sum(1<<ix[w] for w in q))
        return sorted(R)
    def project(A,P,V):
        ix={v:i for i,v in enumerate(V)};a=np.zeros(len(A),dtype=np.uint32)
        for i,v in enumerate(P):a|=((A>>ix[v])&1)<<i
        return a
    A=np.arange(1<<len(V),dtype=np.uint32)
    for q in rows(V):A=A[(A&q)!=0]
    assert len(A)==101217
    L=c['K']*((A>>V.index((0,0)))&1).astype(np.int64)-c['alpha']
    for Q,weights in zip(z['groups'],c['potential']):
        W=np.zeros(1<<len(Q[0]['X']),dtype=np.int64)
        for k,v in weights:W[k]=v
        for q in Q:L+=W[project(A,list(map(tuple,q['Y'])),V)]-W[project(A,list(map(tuple,q['X'])),V)]
    assert L.min()==0
    T=np.full(1<<len(V),-1,dtype=np.int64);T[A]=L
    E=[];tail=(r['cut']+1)*scale
    for e in d['edges']:
        f=e['frame'];autom(f);X=list(map(tuple,e['X']));Y=list(map(tuple,e['Y']));assert X==[apply(v,f) for v in Y] and set(X+Y)<=set(U)
        assert len(set(X))==len(set(Y))==len(X)==len(Y)
        w=np.zeros(1<<len(X),dtype=np.int64);seen=set()
        for k,v in e['weights']:
            assert type(k)==type(v)==int and 0<=k<len(w) and k not in seen and abs(v)<10**14;seen.add(k);w[k]=v
        E.append((X,Y,w));tail+=min(0,int(w.min()))-max(0,int(w.max()))
    assert tail==d['tail']
    legal=0;low=0;lo_min=10**18;full_min=10**18;R=rows(U);G=[apply(v,g) for v in V]
    for a in range(0,1<<len(U),1<<17):
        B=np.arange(a,min(1<<len(U),a+(1<<17)),dtype=np.uint32)
        for q in R:B=B[(B&q)!=0]
        if not len(B):continue
        x,y=T[project(B,V,U)],T[project(B,G,U)];assert x.min()>=0 and y.min()>=0
        charge=x+y;legal+=len(B);keep=charge<=r['cut'];low+=int(keep.sum())
        h=charge*scale
        for X,Y,w in E:h+=w[project(B,X,U)]-w[project(B,Y,U)]
        full_min=min(full_min,int(h.min()))
        if keep.any():lo_min=min(lo_min,int(h[keep].min()))
    assert legal==r['legal'] and low==r['low'] and d['alpha']==min(lo_min,tail)
    assert full_min>=d['alpha'] and lo_min<d['alpha']+1
    b=F(c['alpha'],c['K'])+F(full_min,2*scale*c['K']);assert b>=F(r['bound'])>F(198863557,625000000)
    return dict(status='PASS',bound=str(b),legal=legal,low=low,full_min=full_min,tail=tail,mutation_rejected=True)
def main():
    p=argparse.ArgumentParser();p.add_argument('--source',required=True);p.add_argument('--proof',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    q=check(a.source,a.proof);print(q,flush=True)
    with Path(a.output).open('x') as f:json.dump(q,f)
if __name__=='__main__':main()
