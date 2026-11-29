"""Reconstruct the published hex low-surplus palette independently from
its integer charge tables. Local read-only use under source terms.
No imported/executed author code. Check pointwise charge floors and all
24-bit masks; rederive the six pruning rounds and seven-mask joins."""
import argparse,zipfile,io,hashlib,json,itertools as I
from pathlib import Path
from collections import defaultdict
from fractions import Fraction as F
import numpy as np
def N(v):
    x,y=v;return {(x,y),(x-1,y),(x+1,y),(x,y+(1 if (x+y)%2==0 else -1))}
F0=((0,0),(1,0),(2,0),(2,1),(1,1),(0,1))
D=((-1,-1),(1,-1),(2,0),(1,1),(-1,1),(-2,0))
def move(v,d):return v[0]+d[0],v[1]+d[1]
def face(t):return tuple(move(v,t) for v in F0)
def incident(v):
    x,y=v;return [face((a,b)) for a in range(x-2,x+1) for b in (y-1,y) if (a+b)%2==0 and v in face((a,b))]
def ordered(v,f):
    fs=incident(v);assert len(fs)==3;U=[v]
    for _ in range(3):
        k=f.index(v);P=f[k+1:]+f[:k]
        for u in P:
            if u not in U:U.append(u)
        f=next(g for g in fs if g!=f and P[-1] in g)
    assert len(U)==13
    return U
def rotate(v):
    x,y=v;a=x-1;b=6*y+(-1)**((x+y)%2)-3
    assert (2*a-b)%4==0
    u=(2*a-b)//4+1;B=3*a+b//2+3
    vs=[v0 for v0 in range(-10,11) if 6*v0+(-1)**((u+v0)%2)==B];assert len(vs)==1
    return u,vs[0]
def rowmasks(S):
    ix={v:i for i,v in enumerate(S)};T=set(S);R=set()
    for v in set().union(*(N(w) for w in S)):
        nv=N(v)
        for r in [nv]+[nv^N(u) for u in set().union(*(N(x) for x in nv))-{v}]:
            if r<=T:R.add(sum(1<<ix[w] for w in r))
    return sorted(R,key=int.bit_count)
def proj(A,P,S):
    ix={v:i for i,v in enumerate(S)}
    out=np.zeros_like(A)
    for j,v in enumerate(P):out|=((A>>ix[v])&1)<<j
    return out
def main():
    p=argparse.ArgumentParser();p.add_argument('--archive',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    with zipfile.ZipFile(a.archive) as z:
        d=json.loads(z.read(next(n for n in z.namelist() if n.endswith('/equality/dual18.json'))))
        data=z.read(next(n for n in z.namelist() if n.endswith('/star198660.npy')))
        assert hashlib.sha256(data).hexdigest()=='5acd2811b907aa41cbd10c17ca0c1691535a1c1189a100c3b97e8d1446e0e639'
        expected=set(map(int,np.load(io.BytesIO(data),allow_pickle=False)))
    K=d['den'];E=9240;cut=198660;assert K==66220 and F(cut,165*K)==F(1,55)
    def table(k,n):
        A=np.zeros(n,dtype=np.int64)
        for key,val in d[k].items():assert type(val)==int;A[int(key)]=val
        return A
    rule=table('rule',8192);phi=table('phi',65536);env=table('envelope',65536);req={int(k):v for k,v in d['requests'].items()};W=set(d['W'])
    assert all(v>=0 for v in req.values()) and min(env)>=0 and req.keys()<=W
    Q=sorted(set().union(*(set(face(t)) for t in [(0,0),*D])));G=sorted({move(v,t) for v in Q for t in [(0,0),*D]});assert len(Q)==24 and len(G)==54
    rotations=[Q]
    for _ in range(5):rotations.append([rotate(v) for v in rotations[-1]])
    assert all(set(R)==set(Q) for R in rotations)
    for R in rotations:
        assert set(map(int,proj(np.array(sorted(W),dtype=np.uint32),R,Q)))==W
    b0=[v for v in Q if move(v,(1,1)) in Q];assert len(b0)==16
    rev=proj(np.arange(65536,dtype=np.uint32),[(1-x,-y) for x,y in b0],b0)
    assert np.all(phi+phi[rev]==0)
    for w in W:
        b=int(proj(np.array([w],dtype=np.uint32),b0,Q)[0]);assert env[b]>=req.get(w,0)
    V=ordered(F0[0],F0);A=np.arange(8192,dtype=np.uint32)
    for r in rowmasks(V):A=A[(A&r)!=0]
    assert max(sum(rule[proj(A,ordered(F0[0],f),V)] for f in incident(F0[0])))<=0
    # All central masks, exact envelope inequality and candidate palette.
    R=rowmasks(Q);field=rule+K*(55*(np.arange(8192)%2)-23);central=[ordered(v,F0) for v in F0]
    def quantities(A):
        h=sum(field[proj(A,V,Q)] for V in central);pen=np.zeros(len(A),dtype=np.int64)
        for rot in rotations:
            b=proj(A,[rot[Q.index(v)] for v in b0],Q);h+=phi[b];pen+=env[rev[b]]
        return h,pen
    L=[];legal=0;mn=10**12;Warray=np.array(sorted(W),dtype=np.uint32);base={}
    for lo in range(0,1<<24,1<<18):
        A=np.arange(lo,min(1<<24,lo+(1<<18)),dtype=np.uint32)
        for r in R:A=A[(A&r)!=0]
        legal+=len(A);h,pen=quantities(A);inside=np.isin(A,Warray)
        if (~inside).any():mn=min(mn,int((h-pen)[~inside].min()))
        base.update((int(w),int(x)) for w,x in zip(A[inside],h[inside]))
        L.append(A[inside|((h-pen)<E+cut)])
    assert set(base)==W and mn>=E
    A=np.concatenate(L);history=[len(A)];assert len(A)==141780
    print('legal masks',legal,'outside minimum',mn,'initial near masks',len(A),flush=True)
    # Six synchronous rounds; exact match of shared bits.
    for _ in range(6):
        keep=np.ones(len(A),dtype=bool)
        for x,y in D:
            U=[v for v in Q if (v[0]-x,v[1]-y) in Q]
            b=proj(A,U,Q);c=proj(A,[(u-x,v-y) for u,v in U],Q)
            keep&=np.isin(b,c)
        A=A[keep];history.append(len(A))
    assert history==[141780,1578,852,624,552,540,534];print('mask rounds',history,flush=True)
    # Map local words to common original coordinates and join, using a
    # different face order from the published replay. Every pair of
    # assignments must agree on its entire already assigned overlap.
    idx={v:i for i,v in enumerate(G)};offsets=[(0,0),*D]
    def lift(w,t):return sum(1<<idx[move(v,t)] for j,v in enumerate(Q) if w>>j&1)
    def allbits(t):return sum(1<<idx[move(v,t)] for v in Q)
    full=(1<<24)-1
    # Check pointwise charge floor on whitelist by enumerating all compatible
    # positive request combinations, with the no-request case always allowed.
    wr=np.array(sorted(W),dtype=np.uint32)
    requests=[{int(w):req.get(int(k),0) for w,k in zip(wr,proj(wr,rot,Q))} for rot in rotations]
    masks=[allbits(t) for t in offsets]
    options=[]
    for j,t in enumerate(D):
        opts=[(lift(w,t),requests[(j+3)%6][w]) for w in W if requests[(j+3)%6][w]>0]
        options.append(opts)
    inside_min=10**12
    for w in W:
        start=lift(w,(0,0));menu=[]
        for j,opts in enumerate(options):
            m=masks[j+1];menu.append((m,[(x,c) for x,c in opts if not ((x^start)&m&masks[0])]))
        def pay(i,x,used):
            if i==6:return 0
            m,opts=menu[i]
            return max([pay(i+1,x,used)]+[v+pay(i+1,x|q,used|m) for q,v in opts if not ((q^x)&m&used)])
        h=base[w]+sum(t[w] for t in requests)-pay(0,start,masks[0])
        inside_min=min(inside_min,h)
    assert inside_min>=E
    # Exact near-star join; use all six neighbors in natural order.
    h=quantities(A)[0];base2=dict(zip(map(int,A),map(int,h)))
    demands=[dict(zip(map(int,A),[req.get(int(w),0) for w in proj(A,R,Q)])) for R in rotations]
    J=[];used=0
    for t,m in zip(offsets,masks):
        ov=used&m;used|=m;g=defaultdict(list)
        for w in A:
            x=lift(int(w),t);g[x&ov].append((x,int(w)))
        J.append((ov,g))
    out=set();joined=0
    def rec(i,x,ws):
        nonlocal joined
        if i==7:
            joined+=1;w=ws[0];v=base2[w]-E+sum(demands[j][w]-demands[(j+3)%6][ws[j+1]] for j in range(6));assert v>=0
            if v<cut:out.add(x)
            return
        ov,g=J[i]
        for u,w in g.get(x&ov,()):rec(i+1,x|u,ws+[w])
    rec(0,0,[])
    assert out==expected and len(out)==5748
    print('inside minimum',inside_min,'joined',joined,'near palette',len(out),'PASS',flush=True)
    b=dict(status='PASS',legal_masks=legal,minimum_other=mn,minimum_whitelist=inside_min,mask_rounds=history,joined=joined,near_stars=len(out),threshold='1/55')
    with Path(a.output).open('x') as f:json.dump(b,f)
if __name__=='__main__':main()
