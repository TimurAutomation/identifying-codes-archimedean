"""Independent metric replay of capped weighted marginal certificate, with high-tail bound."""
import argparse,json
from pathlib import Path
from fractions import Fraction as F
from collections import Counter
import numpy as np
def check(source,prior,proof,candidate):
    case=json.loads(Path(candidate).read_text());assert case['status']=='UNSAT_UNCHECKED'
    from truncated_verify_patch import tables,patch,localrows,N
    z=json.loads(Path(source).read_text());c=z['certificate'];d=z['dual'];P,E=tables();K=c['K'];D=d['D'];A=d['alpha'];G=d['potential']
    cost=[[D//12*(m&15).bit_count()-A[t]+sum(G[t][i]) for i,m in enumerate(P[t])] for t in range(3)]
    assert min(map(min,cost))>=0
    pair={};typ={}
    for t,(a,k,b,l,dx,dy,L) in enumerate(E):
        typ[a,b,dx,dy]=(t,False);typ[b,a,-dx,-dy]=(t,True)
        for i,j in L:
            w=-G[a][i][k]-G[b][j][l];assert w>=0;pair[t,i,j]=w
    W={(t,i,j):v for t,i,j,v in c['weights']};assert len(W)==len(c['weights']) and W.keys()<=pair.keys()
    faces=[[(0,0,0),(0,0,1),(0,0,2)],[(0,0,0),(1,0,1),(0,1,2)],[(-1,0,0),(-1,0,2),(0,-1,1),(0,-1,0),(0,0,2),(0,0,1)]]
    r=json.loads(Path(proof).read_text());p=json.loads(Path(prior).read_text());cut=case.get('raw_cut',r['cut']);assert cut>=r['cut'];T=case['threshold'];assert T>=r['threshold'];assert r['status']=='CERTIFICATE' and r['complete'];cert=p['certificate'];scale=cert['scale'];assert type(scale)==int and scale==r['scale'] and scale>0
    site=[];pal=[];charges=[];counts=[Counter(),Counter()];sq=[Counter(),Counter()]
    for s,f in enumerate(faces):
        n=len(f);group=int(s==2);M=[]
        for u,v in zip(f,f[1:]+f[:1]):
            t,rev=typ[u[2],v[2],v[0]-u[0],v[1]-u[1]];counts[group][t]+=1;sq[group][u[2]]+=1
            Z=np.full((169,169),10**12,dtype=np.int64)
            for i,j in E[t][-1]:
                q=(t,i,j)
                if rev:i,j=j,i
                Z[i,j]=K*(cost[u[2]][i]+2*pair[q])+(1 if s<2 else -1)*W.get(q,0)
            M.append(Z)
        # All edge min-marginals. This independently filters the relation
        # before enumerating paths; no per-start tail or discovery routine.
        allowed=[]
        for k in range(n):
            Q=M[(k+1)%n]
            for j in range(2,n):Q=np.min(Q[:,:,None]+M[(k+j)%n][None,:,:],axis=1)
            H=M[k]+Q.T
            assert int(H.min())==c['alpha'][s]
            allowed.append([np.flatnonzero(H[i]<=c['alpha'][s]+cut).tolist() for i in range(169)])
        V=sorted(set().union(*(set(patch(v)) for v in f)));ix={v:i for i,v in enumerate(V)};R=localrows(V)
        Q=[[sum(1<<ix[v] for j,v in enumerate(patch(e)) if m>>j&1) for m in P[e[2]]] for e in f];masks=[sum(1<<ix[v] for v in patch(e)) for e in f]
        # Independently walk the cycle in REVERSE order. For each initial
        # square, calculate a lower bound on the remaining reverse path,
        # and check necessary rows as soon as all their bits are fixed.
        # This avoids enumerating millions of impossible expensive paths.
        order=[0]+list(range(n-1,0,-1));B=[M[(order[k+1])%n].T for k in range(n-1)]+[M[0].T]
        vals={};paths=0;visited=0;fixed=0;tests=[]
        for k in order:
            old=fixed;fixed|=masks[k];tests.append([z for z in R if z&fixed==z and z&old!=z])
        for first in range(169):
            tail=[None]*n;tail[-1]=B[-1][:,first]
            for k in range(n-2,-1,-1):tail[k]=np.min(B[k]+tail[k+1][None,:],axis=1)
            limit=c['alpha'][s]+cut
            if tail[0][first]>limit:continue
            def rec(k,last,word,used,total):
                nonlocal paths,visited
                visited+=1
                if k==n:
                    paths+=1;v=total+int(B[-1][last,first])-c['alpha'][s]
                    assert 0<=v<=cut and all(word&z for z in R)
                    assert word not in vals or vals[word]==v;vals[word]=v;return
                j=order[k]
                for i in np.flatnonzero(B[k-1][last]+tail[k]<=limit-total):
                    i=int(i);w=Q[j][i]
                    if (w^word)&used&masks[j]:continue
                    new=word|w
                    if not all(new&z for z in tests[k]):continue
                    rec(k+1,i,new,used|masks[j],total+int(B[k-1][last,i]))
            w=Q[0][first]
            if all(w&z for z in tests[0]):rec(1,first,w,masks[0],0)
        site.append(V);pal.append(np.array(sorted(vals),dtype=np.uint64));charges.append(np.array([vals[w]*scale for w in sorted(vals)],dtype=np.int64));print('independent face',s,'paths',paths,'visited',visited,'words',len(vals),flush=True)
    assert counts[0]==counts[1]==Counter(range(6)) and sq[0]==sq[1]==Counter({0:2,1:2,2:2})
    # Recompute previous potentials on all reconstructed words, using
    # the larger cutoff needed by the new cluster threshold.
    tail=[(cut+1)*scale-cert['alpha'][t] for t in range(3)]
    for t in range(3):charges[t]-=cert['alpha'][t]
    def project(A,idx):
        Q=np.zeros(len(A),dtype=np.uint64)
        for k,i in enumerate(idx):Q|=((A>>i)&1)<<k
        return Q
    for e in cert['edges']:
        a,b,dx,dy=e['key'];pts=e['points'];assert all(site[a][i]==(site[b][j][0]+dx,site[b][j][1]+dy,*site[b][j][2:]) for i,j in pts)
        W=np.zeros(1<<len(pts),dtype=np.int64)
        for k,v in e['weights']:W[k]=v
        for t,h,sg in [(a,0,1),(b,1,-1)]:
            charges[t]+=sg*W[project(pal[t],[q[h] for q in pts])];tail[t]+=min(0,int((sg*W).min()))
    assert tail==[v+(cut-r['cut'])*scale for v in r['face_tail']] and min(tail)>T
    for t in range(3):
        assert charges[t].min()>=0;ok=charges[t]<=T;pal[t]=pal[t][ok];charges[t]=charges[t][ok]
    assert min(tail)>T
    # Reconstruct cluster in a different order: first two triangles,
    # then dodecagon. Full actual shared bits and all metric rows.
    B=[[(v[0]+dx,v[1]+dy,*v[2:]) for v in site[t]] for t,(dx,dy) in enumerate(r['offsets'])]
    U=sorted(set().union(*map(set,B)));assert U==list(map(tuple,r['sites']))
    ix={v:i for i,v in enumerate(U)};masks=[sum(1<<ix[v] for v in P) for P in B];words=[]
    for t in range(3):
        L=np.zeros(len(pal[t]),dtype=np.uint64)
        for k,v in enumerate(B[t]):L|=((pal[t]>>k)&1)<<ix[v]
        words.append([(int(w),int(c)) for w,c in zip(L,charges[t])])
    from collections import defaultdict
    R=localrows(U);tables=[];used=0
    for t in range(3):
        ov=used&masks[t];used|=masks[t];G=defaultdict(list)
        for w,cost in words[t]:G[w&ov].append((w,cost))
        tables.append((ov,G))
    vals={};count=0
    for w,c0 in words[0]:
        ov,G=tables[1]
        for v,c1 in G.get(w&ov,()):
            s=c0+c1
            if s>T:continue
            x=w|v;ov2,G2=tables[2]
            for q,c2 in G2.get(x&ov2,()):
                h=s+c2;y=x|q
                if h<=T and all(y&b for b in R):
                    assert y not in vals or vals[y]==h;vals[y]=h;count+=1
    assert vals;print('independent cluster',len(U),'legal low',len(vals),'joins',count,flush=True)
    A=np.array(sorted(vals),dtype=np.uint64);C=np.array([vals[int(w)] for w in A],dtype=np.int64)
    new=r['certificate'];tail0=T+1;seen=set()
    for e in new['edges']:
        dx,dy=e['key'];key=(dx,dy);assert key!=(0,0) and key not in seen and (-dx,-dy) not in seen;seen.add(key)
        pts=e['points'];assert len(set(map(tuple,pts)))==len(pts) and all(U[i]==(U[j][0]+dx,U[j][1]+dy,*U[j][2:]) for i,j in pts)
        W={};p0=project(A,[i for i,j in pts]);p1=project(A,[j for i,j in pts])
        for k,v in e['weights']:
            assert type(k)==type(v)==int and 0<=k<1<<len(pts) and k not in W and abs(v)<10**14;W[k]=v
        C+=np.array([W.get(int(k),0) for k in p0],dtype=np.int64)-np.array([W.get(int(k),0) for k in p1],dtype=np.int64)
        tail0+=min([0,*W.values()])-max([0,*W.values()])
    alpha=new['alpha'];assert C.min()>=alpha and tail0-alpha>=case['cut'] and tail0-alpha==case['tail']
    A=A[C-alpha<case['cut']];assert len(A)==case['states']
    for clause in case['local_clauses']:
        assert clause and len(set(map(abs,clause)))==len(clause) and all(1<=abs(v)<=len(U) for v in clause)
        valid=np.zeros(len(A),dtype=bool)
        for v in clause:valid|=(((A>>(abs(v)-1))&1)!=0)==(v>0)
        assert valid.all(),'invalid necessary clause'
    P=list(map(tuple,case['patch']));assert P and len(P)==len(set(P))
    V=[[(x+u,y+v,*w) for u,v,*w in U] for x,y in P];S=sorted(set().union(*map(set,V)));assert S==list(map(tuple,case['sites']))
    ix={v:i+1 for i,v in enumerate(S)}
    C=set(tuple(i+1 for i in range(len(S)) if row>>i&1) for row in localrows(S))
    for q in V:
        for cl in case['local_clauses']:C.add(tuple(sorted(ix[q[abs(v)-1]]*(1 if v>0 else -1) for v in cl)))
    C=sorted(C,key=lambda r:(len(r),r));f=Path(candidate).parent/case['cnf']
    import hashlib
    assert hashlib.sha256(f.read_bytes()).hexdigest()==case['sha256']
    with f.open() as fh:
        assert next(fh).split()==['p','cnf',str(len(S)),str(len(C))]
        for row in C:assert list(map(int,next(fh).split()))==list(row)+[0]
        assert not fh.read().strip()
    assert F(p['bound'])+F(alpha,scale*4*K*D)==F(r['bound'])
    b=F(r['bound'])+F(case['cut'],len(P)*scale*4*K*D);assert b==F(case['bound'])>F(209426066357,486864000000)
    return dict(status='ENCODING_PASS',bound=str(b),legal_clusters=len(vals),low_words=len(A),patch=len(P),local_clauses=len(case['local_clauses']),cnf_clauses=len(C),cnf_vars=len(S),sha256=case['sha256'])
def main():
    p=argparse.ArgumentParser()
    for x in ('source','prior','proof','candidate','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();r=check(a.source,a.prior,a.proof,a.candidate);print(r,flush=True);Path(a.output).write_text(json.dumps(r))
if __name__=='__main__':main()
