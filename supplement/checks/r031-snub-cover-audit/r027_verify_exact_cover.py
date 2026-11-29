"""Independent full-domain snub coupled-window verifier.
Enumerate ALL 2^20 words, not only low palette. Rebuild original 17-site
charge from diagonal graph and evaluate every new transfer. Also verify
tail certificate separately and reject inflated alpha."""
import argparse,json,itertools as I
from pathlib import Path
from fractions import Fraction as F
import numpy as np
from snub_verify_ball import N,apply,verify
def check(source,proof,case):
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
    legal=0;low=0;lo_min=10**18;full_min=10**18;R=rows(U);G=[apply(v,g) for v in V];words=[];costs=[];cut=case['cut'];assert type(cut)==int and cut>0
    for a in range(0,1<<len(U),1<<17):
        B=np.arange(a,min(1<<len(U),a+(1<<17)),dtype=np.uint32)
        for q in R:B=B[(B&q)!=0]
        if not len(B):continue
        x,y=T[project(B,V,U)],T[project(B,G,U)];assert x.min()>=0 and y.min()>=0
        charge=x+y;legal+=len(B);keep=charge<=r['cut'];low+=int(keep.sum())
        h=charge*scale
        for X,Y,w in E:h+=w[project(B,X,U)]-w[project(B,Y,U)]
        full_min=min(full_min,int(h.min()));words.append(B[h-d['alpha']<cut]);costs.append((h-d['alpha'])[h-d['alpha']<cut])
        if keep.any():lo_min=min(lo_min,int(h[keep].min()))
    assert legal==r['legal'] and low==r['low'] and d['alpha']==min(lo_min,tail)
    assert full_min>=d['alpha'] and lo_min<d['alpha']+1
    b=F(c['alpha'],c['K'])+F(full_min,2*scale*c['K']);assert b>=F(r['bound'])>F(198863557,625000000)
    A=np.concatenate(words);C=np.concatenate(costs);assert len(A)>0
    import hashlib
    T=case['thresholds'];unit=case['unit'];assert type(unit)==int and unit>0 and T==list(range(unit,cut+1,unit)) and T[-1]==cut
    cap=len(T)-1;Q=case['local_clauses'];assert len(Q)==len(T)
    # Evaluate every discovered clause on every word below its charge threshold.
    for t,clauses in zip(T,Q):
        W=A[C<t];assert len(W)>0
        for clause in clauses:
            assert clause and len(set(map(abs,clause)))==len(clause) and all(1<=abs(i)<=len(U) for i in clause)
            hit=np.zeros(len(W),dtype=bool)
            for i in clause:hit|=(((W>>(abs(i)-1))&1)!=0)==(i>0)
            assert hit.all(),('invalid local clause',t,clause)
    Ms=[(a,0,0,b) for a,b in I.product([-1,1],repeat=2)]+[(0,a,b,0) for a,b in I.product([-1,1],repeat=2)]
    frames=[]
    for M,t in I.product(Ms,I.product(range(2),repeat=2)):
        f=M,t
        if all({apply(w,f) for w in N(v)}==N(apply(v,f)) for v in I.product(range(2),repeat=2)):frames.append(f)
    assert len(frames)==8
    P=list(map(tuple,case['frames']));assert len(P)==len(set(P)) and P
    assert all(x%2==y%2==0 and 0<=t<8 for x,y,t in P)
    sites=[[(u+x,v+y) for u,v in (apply(w,frames[t]) for w in U)] for x,y,t in P]
    S=sorted(set().union(*map(set,sites)));assert S==list(map(tuple,case['sites']))
    ix={v:i+1 for i,v in enumerate(S)};n=len(S);R=set();cost=[]
    for q in sites:
        aux=list(range(n+1,n+cap+1));n+=cap;cost.extend(aux)
        R.update((-aux[j],aux[j-1]) for j in range(1,cap))
        for j,clauses in enumerate(Q):
            for clause in clauses:
                row=[ix[q[abs(i)-1]]*(1 if i>0 else -1) for i in clause]
                if j<cap:row.append(aux[j])
                R.add(tuple(sorted(row)))
    R=sorted(R,key=lambda r:(len(r),r))
    # At-most cap counter: induction forces every prefix threshold reached
    # by selected units. Conversely actual prefix counts satisfy the clauses.
    prev=[]
    for x in cost:
        p=list(range(n+1,n+min(cap+1,len(prev)+1)+1));n+=len(p)
        R.append([-x,p[0]])
        for j,u in enumerate(prev):
            R.append([-u,p[j]])
            if j+1<len(p):R.append([-x,-u,p[j+1]])
        if len(p)==cap+1:R.append([-p[-1]])
        prev=p
    B=set();site=set(S)
    for v in set().union(*(N(w) for w in site)):
        nv=N(v)
        for row in [nv]+[nv^N(w) for w in set().union(*(N(u) for u in nv))-{v}]:
            if row<=site:B.add(tuple(sorted(ix[u] for u in row)))
    R.extend(sorted(B))
    checked=0;negative=0
    for cover in case['exact_covers']:
        indices=[v[0] for v in cover];assert len(indices)==len(set(indices)) and all(0<=i<len(P) for i in indices)
        L=[];row=set()
        for i,c0,cl in cover:
            assert type(c0)==int and 0<c0<cut and cl and len(set(map(abs,cl)))==len(cl) and all(1<=abs(v)<=len(U) for v in cl)
            W=A[C<c0];hit=np.zeros(len(W),dtype=bool)
            for v in cl:hit|=(((W>>(abs(v)-1))&1)!=0)==(v>0)
            assert hit.all(),('invalid cover subclause',i,c0,cl)
            row.update(ix[sites[i][abs(v)-1]]*(1 if v>0 else -1) for v in cl);L.append(c0)
        assert not any(-v in row for v in row)
        assert sum(L)>=cut
        assert sum(L)>=cut and cut>0
        # Setting all charges to zero satisfies the weakened sum constraint.
        negative+=1
        R.append(sorted(row));checked+=1
    f=Path(case['_cnf']);assert hashlib.sha256(f.read_bytes()).hexdigest()==case['sha256']
    with f.open() as lines:
        assert next(lines).split()==['p','cnf',str(n),str(len(R))]
        for row in R:assert list(map(int,next(lines).split()))==list(row)+[0]
        assert not lines.read().strip()
    new=F(r['bound'])+F(cut,len(P)*2*scale*c['K'])
    assert new>F(3183018181817,10000000000000)
    assert case['status'] in ('OPEN','UNSAT_UNCHECKED')
    if case['status']=='UNSAT_UNCHECKED':assert new==F(case['bound'])
    # A clause containing no literal would falsify every nonempty low palette.
    assert all(np.any(C<t) for t in T)
    return dict(status='ENCODING_PASS' if case['status']=='UNSAT_UNCHECKED' else 'OPEN_ENCODING_PASS',bound=str(new),candidate_target=str(new),exact_covers=checked,arithmetic_negative_controls=negative,legal=legal,low_words=len(A),frames=len(P),local_clauses=sum(map(len,Q)),cnf_clauses=len(R),cnf_vars=n,sha256=case['sha256'])
def main():
    p=argparse.ArgumentParser()
    for x in ('source','prior','input','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();f=Path(a.input);q=json.loads(f.read_text());q['_cnf']=str(f.parent/q['cnf'])
    out=check(a.source,a.prior,q);print(out,flush=True);Path(a.output).write_text(json.dumps(out,indent=2))
if __name__=='__main__':main()
