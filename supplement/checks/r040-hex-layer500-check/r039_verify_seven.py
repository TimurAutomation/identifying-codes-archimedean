"""Independent exact replay of simultaneous seven-face charge proof.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Verify all original mask costs, partial request maxima and spatial obstruction
optima-side-effects: own-state
"""
import argparse,json,zipfile,itertools as I,copy
from pathlib import Path
from fractions import Fraction as F
from collections import defaultdict
import numpy as np
from r017_hex_prior_palette import F0,D,face,incident,ordered,rotate
from r017_verify_global import spatial
from r028_verify_hex_witness import hood
def add(a,b):return a[0]+b[0],a[1]+b[1]
def project(A,P,Q):
    ix={v:i for i,v in enumerate(Q)};v=np.zeros(len(A),dtype=np.uint64)
    for k,p in enumerate(P):v|=((A>>ix[p])&1)<<k
    return v
def rows(S):
    ix={v:i for i,v in enumerate(S)};T=set(S);out=set()
    lo=[min(v[i] for v in S)-3 for i in (0,1)];hi=[max(v[i] for v in S)+3 for i in (0,1)]
    for v in I.product(*(range(x,y+1) for x,y in zip(lo,hi))):
        H=hood(v)
        for r in [H]+[H^hood(w) for w in {u for t in H for u in hood(t)}-{v}]:
            if r<=T:out.add(sum(1<<ix[x] for x in r))
    assert all(out);return sorted(out)
def main():
    p=argparse.ArgumentParser()
    for x in ('archive','input','output'):p.add_argument('--'+x,required=True)
    p.add_argument('--layer-base');a=p.parse_args();z=json.loads(Path(a.input).read_text());cut=z['cut'];r=z['palette'];rounds=r['rounds']
    with zipfile.ZipFile(a.archive) as f:d=json.loads(f.read(next(n for n in f.namelist() if n.endswith('/equality/dual18.json'))))
    den=d['den'];assert den==66220
    def table(k,n):
        A=np.zeros(n,dtype=np.int64)
        for u,v in d[k].items():assert type(v)==int;A[int(u)]=v
        return A
    rule=table('rule',8192);phi=table('phi',65536);env=table('envelope',65536);requests={int(k):v for k,v in d['requests'].items()};assert min(requests.values())>=0
    Q=sorted(set().union(*(set(face(t)) for t in [(0,0),*D])));offsets=[(0,0),*D];G=sorted({add(v,t) for v in Q for t in offsets});assert len(Q)==24 and len(G)==54
    rot=[Q]
    for _ in range(5):rot.append([rotate(v) for v in rot[-1]])
    ix={v:i for i,v in enumerate(Q)};gi={v:i for i,v in enumerate(G)}
    b0=[v for v in Q if add(v,(1,1)) in ix];rev=project(np.arange(65536,dtype=np.uint64),[(1-x,-y) for x,y in b0],b0)
    assert np.all(phi+phi[rev]==0)
    field=rule+den*(55*(np.arange(8192)%2)-23);R=rows(Q);req=table('requests',1<<24)
    A=[];H=[];legal=0
    for lo in range(0,1<<24,1<<18):
        W=np.arange(lo,min(lo+(1<<18),1<<24),dtype=np.uint64)
        for v in R:W=W[(W&v)!=0]
        legal+=len(W);c=sum(field[project(W,ordered(v,F0),Q)] for v in F0)
        e=-sum(rule[project(W,ordered(v,f),Q)] for v in F0 for f in incident(v));assert e.min()>=0
        pen=np.zeros(len(W),dtype=np.int64)
        for u in rot:
            b=project(W,[u[ix[v]] for v in b0],Q);c+=phi[b]+req[project(W,u,Q)];pen+=env[rev[b]]
        H0=3*(c-9240)+e;ok=H0-3*pen<cut;A.append(W[ok]);H.append(H0[ok])
    A=np.concatenate(A);H=np.concatenate(H);assert legal==5777479
    hist=[len(A)]
    for _ in range(rounds):
        keep=np.ones(len(A),dtype=bool)
        for dx,dy in D:
            P=[v for v in Q if (v[0]+dx,v[1]+dy) in ix]
            X=project(A,P,Q);Y=project(A,[(x+dx,y+dy) for x,y in P],Q);keep&=np.isin(X,Y)
        A=A[keep];H=H[keep];hist.append(len(A))
    assert hist==r['hist'];print('independent masks',legal,hist,flush=True)
    # Independently enumerate all compatible seven-tuples, reverse order.
    # Costs of outside requests are maximal over explicitly matched patterns,
    # expressed in physical coordinates rather than inverse bit permutations.
    tab={};sparse={}
    for t in offsets:
        for j,u in enumerate(D):
            v=add(t,u);k=(j+3)%6;key=(v,k)
            if key in tab:continue
            known=[(i,gi[add(x,v)]) for i,x in enumerate(rot[k]) if add(x,v) in gi]
            mask=sum(1<<q for i,q in known);C={}
            for w,pay in requests.items():
                b=sum(1<<q for i,q in known if w>>i&1)
                C[b]=max(C.get(b,0),pay)
            tab[key]=(mask,C)
    R=rows(G);seq=[6,5,4,3,2,1,0];J=[];used=0
    for k in seq:
        p=[gi[add(v,offsets[k])] for v in Q];m=sum(1<<i for i in p);ov=used&m;used|=m
        M=defaultdict(list)
        for i,w in enumerate(A):
            x=sum(1<<j for h,j in enumerate(p) if int(w)>>h&1);M[x&ov].append((x,i))
        J.append((ov,M))
    S=set();counts=[0]*8;joined=0
    def dfs(i,w,L):
        nonlocal joined
        if i==7:
            if not all(w&r0 for r0 in R):return
            joined+=1;K=[0]*7
            for j,v in zip(seq,L):K[j]=v
            for k,t in enumerate(offsets):
                cost=int(H[K[k]])
                for j,u in enumerate(D):
                    mask,C=tab[add(t,u),(j+3)%6];cost-=3*C.get(w&mask,0)
                if k==0:
                    # exact central request: full requesting window is known
                    assert cost>=0
                    if cost<cut:counts[0]+=1
                if cost>=cut:return
                counts[k+1]+=1
            S.add(w);return
        ov,M=J[i]
        for x,j in M.get(w&ov,()):dfs(i+1,w|x,L+[j])
    dfs(0,0,[])
    assert joined==r['joined'] and counts==r['filter_counts'] and len(S)==counts[-1]
    print('independent joined',joined,'filter',counts,flush=True)
    A=np.array(sorted(S),dtype=np.uint64);P=[(*v,0) for v in map(tuple,z['star_centers'])]
    assert len(P)==len(set(P))
    def ball(k):
        U={(0,0)}
        for _ in range(k):U={add(v,t) for v in U for t in offsets}
        return U
    U={add(v[:2],t) for v in P for t in ball(rounds+1)}
    assert U==set(map(tuple,z['face_support'])) and len(U)==z['cover']
    def check_bound(cover,b):
        assert cover==len(U) and F(b)==F(18,43)+F(cut,3*165*den*2*cover)
    check_bound(z['cover'],z['bound'])
    if not a.layer_base:assert F(z['bound'])>F(6083779,14531979)
    try:check_bound(z['cover']-1,z['bound'])
    except AssertionError:pass
    else:raise AssertionError('incorrect cover accepted')
    ok,trace,arcs=spatial(P,[G],[A],lambda v,dx,dy:(v[0]+dx,v[1]+dy));assert ok
    out=dict(status='PASS',bound=z['bound'],cover=len(U),masks=hist,joined=joined,filter=counts,arcs=arcs,trace=trace,negative_controls=1)
    if a.layer_base:
        h=json.loads(Path(a.layer_base).read_text());assert h['status']=='PASS' and h['cover']==215 and F(h['bound'])==F(1966984,4698309)
        assert 0<cut<750000 and len(U)<215
        mean=F(cut,len(U))+F(750000-cut,215)
        b=F(18,43)+mean/(3*165*den*2)
        assert b>F(h['bound']);out.update(cut=cut,combined_bound=str(b),combined_mean=str(mean),high_cover=215,high_cut=750000)
    print(out,flush=True);Path(a.output).write_text(json.dumps(out))
if __name__=='__main__':main()
