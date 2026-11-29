"""Independent checker for R017's three GLOBAL lower improvements.
No discovery modules. Hex uses the cited published complete near-star
palette as a premise; source verification package stays local. Truncated
reconstructs all metric face constraints and exact palettes from original
states. Snub independently reconstructs original charges and tree updates."""
import argparse,json,io,zipfile,hashlib,itertools as I
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
import numpy as np
def plus(p,q):return tuple(a+b for a,b in zip(p,q))
def relation(A,B,pts):
    u=np.zeros(len(A),dtype=np.uint64);v=np.zeros(len(B),dtype=np.uint64)
    for k,(i,j) in enumerate(pts):u|=((A>>i)&1)<<k;v|=((B>>j)&1)<<k
    # Shared pattern equality encoded by index in a common sorted alphabet.
    U=np.unique(np.concatenate([u,v]))
    return np.searchsorted(U,u),np.searchsorted(U,v),len(U)
def spatial(P,sites,A,translate):
    # Synchronous full rounds, unlike discovery's incremental queue.
    index=[{v:i for i,v in enumerate(S)} for S in sites];cache={};arcs=[]
    for i,x in enumerate(P):
        for j,y in enumerate(P):
            if i==j:continue
            key=(x[-1],y[-1],y[0]-x[0],y[1]-x[1]);a,b,dx,dy=key
            if key not in cache:
                pts=[(k,index[b][v]) for k,u in enumerate(sites[a]) if (v:=translate(u,-dx,-dy)) in index[b]]
                cache[key]=relation(A[a],A[b],pts) if pts else None
            if cache[key] is not None:arcs.append((i,j,cache[key]))
    D=[np.ones(len(A[x[-1]]),dtype=bool) for x in P]
    trace=[]
    for step in range(100):
        E=[d.copy() for d in D]
        for i,j,(u,v,n) in arcs:
            h=np.zeros(n,dtype=bool);h[v[D[j]]]=True;E[i]&=h[u]
        c=[int(d.sum()) for d in E];trace.append((min(c),sum(c)))
        if not min(c):return True,trace,len(arcs)
        if all(np.array_equal(a,b) for a,b in zip(D,E)):return False,trace,len(arcs)
        D=E
    raise ValueError('independent replay cap')
def hexcheck(archive,path):
    with zipfile.ZipFile(archive) as z:
        name=next(n for n in z.namelist() if n.endswith('/star198660.npy'))
        data=z.read(name);assert hashlib.sha256(data).hexdigest()=='5acd2811b907aa41cbd10c17ca0c1691535a1c1189a100c3b97e8d1446e0e639'
        A=np.load(io.BytesIO(data),allow_pickle=False).astype(np.uint64)
    # Reconstruct actual seven-face support from hexagons incident to
    # central vertices, then their adjacent translated masks.
    def polygon(x,y):return {(x,y),(x+1,y),(x+2,y),(x,y+1),(x+1,y+1),(x+2,y+1)}
    central=polygon(0,0)
    F0=[(x,y) for x,y in I.product(range(-2,3),range(-1,2)) if (x+y)%2==0 and polygon(x,y)&central]
    assert len(F0)==7
    Q=sorted(set().union(*(polygon(x,y) for x,y in F0)));G=sorted({(x+a,y+b) for x,y in Q for a,b in F0})
    assert len(Q)==24 and len(G)==54 and len(A)==len(set(A))==5748
    z=json.loads(Path(path).read_text());P=[(*p,0) for p in z['star_centers']];assert len(P)==len(set(P))
    ok,trace,arcs=spatial(P,[G],[A],lambda v,dx,dy:(v[0]+dx,v[1]+dy));assert ok
    R={(0,0)}
    for _ in range(7):R={plus(u,v) for u in R for v in F0}
    assert len(R)==169
    U={plus(p[:2],d) for p in P for d in R}
    assert U==set(map(tuple,z['face_support'])) and len(U)==z['cover']
    b=F(18,43)+F(1,110*len(U));assert str(b)==z['bound'] and b>F(1427623,3410330)
    return dict(status='PASS_CONDITIONAL_ON_PUBLISHED_PALETTE',bound=str(b),support=len(U),arcs=arcs,rounds=trace)
def truncatedcheck(source,proof):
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
    result=json.loads(Path(proof).read_text());r=max((x for x in result['results'] if 'bound' in x),key=lambda x:F(x['bound']));cut=r['cut']
    site=[];pal=[];counts=[Counter(),Counter()];sq=[Counter(),Counter()]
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
        vals=set();paths=0
        def dfs(seq,word,used,total):
            nonlocal paths
            i=len(seq)
            if i==n:
                paths+=1
                if seq[0] in allowed[-1][seq[-1]] and total+int(M[-1][seq[-1],seq[0]])<=c['alpha'][s]+cut and all(word&z for z in R):vals.add(word)
                return
            for j in allowed[i-1][seq[-1]]:
                w=Q[i][j]
                if (w^word)&used&masks[i]:continue
                dfs(seq+[j],word|w,used|masks[i],total+int(M[i-1][seq[-1],j]))
        for i in range(169):
            if allowed[0][i]:dfs([i],Q[0][i],masks[0],0)
        assert len(vals)==r['counts'][s]
        site.append(V);pal.append(np.array(sorted(vals),dtype=np.uint64));print('independent face',s,'paths',paths,'words',len(vals),flush=True)
    assert counts[0]==counts[1]==Counter(range(6)) and sq[0]==sq[1]==Counter({0:2,1:2,2:2})
    S=[tuple(x) for x in r['patch']];assert len(S)==len(set(S));ok,trace,arcs=spatial(S,site,pal,lambda v,dx,dy:(v[0]+dx,v[1]+dy,*v[2:]));assert ok
    mult=max(Counter(x[2] for x in S).values());assert mult==r['multiplicity']
    b=F(c['bound'])+F(cut+1,4*K*D*mult);assert b==F(r['bound'])==F(result['best'])
    return dict(status='PASS',bound=str(b),cut=cut,multiplicity=mult,states=list(map(len,pal)),patch=len(S),arcs=arcs,rounds=trace)
def snubcheck(source,proof):
    from snub_verify_ball import N,apply,verify
    z=json.loads(Path(source).read_text());c=z['certificate'];assert verify(z)==F(636363,2000000)
    p=json.loads(Path(proof).read_text());V=sorted(set().union(*(N(v) for v in N((0,0)))));ix={v:i for i,v in enumerate(V)};S=set(V)
    R=set()
    for v in set().union(*(N(w) for w in S)):
        nv=N(v)
        for r in [nv]+[nv^N(w) for w in set().union(*(N(x) for x in nv))-{v}]:
            if r<=S:R.add(sum(1<<ix[w] for w in r))
    A=np.arange(1<<len(V),dtype=np.uint32)
    for r in sorted(R):A=A[(A&r)!=0]
    assert len(A)==101217
    def project(X):
        Q=np.zeros(len(A),dtype=np.uint32)
        for k,v in enumerate(X):Q|=((A>>ix[v])&1)<<k
        return Q
    L=c['K']*((A>>ix[(0,0)])&1).astype(np.int64)-c['alpha']
    for group,table in zip(z['groups'],c['potential']):
        W=np.zeros(1<<len(group[0]['X']),dtype=np.int64)
        for k,v in table:W[k]=v
        for g in group:L+=W[project(list(map(tuple,g['Y'])))];L-=W[project(list(map(tuple,g['X'])))]
    assert int(L.min())==0
    scale=p['scale'];assert type(scale)==int and scale>0;L*=scale
    W=p['weights'];assert all(type(w)==int and w>=0 for w in W) and len(W)==len(p['frames']) and sum(W)>0
    # Direct geometry of each affine frame, ordered by source-side sites.
    T=[]
    for (M,t),w in zip(p['frames'],W):
        assert all({apply(x,(M,t)) for x in N(v)}==N(apply(v,(M,t))) for v in I.product(range(2),repeat=2))
        if not w:continue
        Y=[v for v in V if apply(v,(M,t)) in S];X=[apply(v,(M,t)) for v in Y];assert Y
        # Independent grouping by sorted projected value and segmented min.
        u,v=project(X),project(Y);order=np.argsort(v,kind='stable');ids,first=np.unique(v[order],return_index=True);T.append((u,order,ids,first,w))
    mins=[int(L.min())]
    for _ in range(p['rounds']):
        Z=np.zeros(len(L),dtype=np.int64);assert int(L.max())*sum(W)<2**62
        for u,order,ids,first,w in T:
            h=np.full(1<<int(max(int(u.max()),int(ids.max()))).bit_length(),int(L.max()),dtype=np.int64)
            h[ids]=np.minimum.reduceat(L[order],first);Z+=w*h[u]
        L=Z//sum(W);mins.append(int(L.min()))
    assert mins==p['mins'] and L.tolist()==p['final']
    b=F(c['alpha'],c['K'])+F(mins[-1],scale*c['K']);assert str(b)==p['bound'] and b>F(636363,2000000)
    return dict(status='PASS',bound=str(b),rounds=p['rounds'],masks=len(A),minimum=mins[-1])
def main():
    p=argparse.ArgumentParser();p.add_argument('--mode',choices=['hex','truncated','snub'],required=True);p.add_argument('--source',required=True);p.add_argument('--proof',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    x={'hex':hexcheck,'truncated':truncatedcheck,'snub':snubcheck}[a.mode](a.source,a.proof);print(x,flush=True)
    with Path(a.output).open('x') as f:json.dump(x,f)
if __name__=='__main__':main()
