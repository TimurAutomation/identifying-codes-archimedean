"""Independent metric reconstruction and proof-tree checker for 4.6.12.
No solver, no NumPy, no floating point. Geometry in Q(sqrt(3)).
"""
import itertools as it,json,argparse,time
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path

def corners(t):
    i,j,s=t
    return ((i,j),(i+1,j),(i,j+1)) if s==0 else ((i+1,j+1),(i+1,j),(i,j+1))
def vertex_position(v):
    i,j,d,s,k=v
    U=corners((i,j,0));p,q=sorted(x for r,x in enumerate(U) if r!=d)
    if k:p,q=q,p
    T=corners((i,j,0) if not s else ((i,j,1),(i-1,j,1),(i,j-1,1))[d])
    assert p in T and q in T
    # Scale unit-edge Euclidean coordinates by 3. Basis angle 60 degrees.
    return ((6*p[0]+3*q[0],sum(x for x,y in T)),(6*p[1]+3*q[1],sum(y for x,y in T)))
def metric2(v,w):
    x,y=vertex_position(v);u,t=vertex_position(w)
    a,b=x[0]-u[0],x[1]-u[1];c,d=y[0]-t[0],y[1]-t[1]
    return (a*a+3*b*b+c*c+3*d*d+a*c+3*b*d,2*a*b+2*c*d+a*d+b*c)
@lru_cache(None)
def neighbors(d,s,k):
    v=(0,0,d,s,k)
    return tuple(w for w in it.product(range(-2,3),range(-2,3),range(3),range(2),range(2)) if metric2(v,w)==(9,0))
def N(v):
    i,j,d,s,k=v
    return {v}|{(i+x,j+y,e,t,l) for x,y,e,t,l in neighbors(d,s,k)}
def bridge(v):
    return next(w for w in N(v) if w[:3]!=v[:3])
def patch(e):
    V=[(*e,s,k) for s,k in it.product(range(2),repeat=2)]
    return V+[bridge(v) for v in V]
def localrows(V):
    S=set(V);ix={v:i for i,v in enumerate(V)}
    # Independent necessary rows, from direct metric graph.
    R=set()
    for v in set().union(*(N(w) for z in S for w in N(z))):
        n=N(v)
        for row in [n]+[n^N(w) for w in set().union(*(N(x) for x in n))-{v}]:
            if row<=S:R.add(sum(1<<ix[x] for x in row))
    assert 0 not in R
    return sorted(R)
def allowed(V):
    rows=localrows(V)
    return [m for m in range(1<<len(V)) if all(m&r for r in rows)]
def tables():
    for d,s,k in it.product(range(3),range(2),range(2)):
        v=(0,0,d,s,k);assert len(N(v))==4 and all(v in N(w) for w in N(v))
    P=[allowed(patch((0,0,d))) for d in range(3)];maps=[{m:i for i,m in enumerate(p)} for p in P]
    E=[];seen=set()
    for d in range(3):
        S=patch((0,0,d))
        for k,v in enumerate(S[:4]):
            w=bridge(v);f=w[:3];l=2*w[3]+w[4];a,b,e=f
            if (e,l,d,k,-a,-b) in seen:continue
            seen.add((d,k,e,l,a,b))
            T=patch(f);U=list(dict.fromkeys(S+T));ix={v:i for i,v in enumerate(U)}
            def dec(x,V):return sum(((x>>ix[v])&1)<<i for i,v in enumerate(V))
            pairs=[(maps[d][dec(m,S)],maps[e][dec(m,T)]) for m in allowed(U)]
            E.append((d,k,e,l,a,b,pairs))
    assert list(map(len,P))==[169]*3 and [len(x[-1]) for x in E]==[7400]*6
    return P,E
def proof_model(P,E,c):
    D=c['D'];A=c['alpha'];G=c['potential'];assert D%12==0 and F(sum(A),D)==F(3,7)
    Q=[];positive=[]
    for d,p in enumerate(P):
        q=[]
        for i,x in enumerate(p):
            v=(x&15).bit_count()*(D//12)-A[d]+sum(G[d][i])
            assert v>=0
            if v:q.append(None);positive.append(v)
            else:q.append(i)
        Q.append([x for x in q if x is not None])
    R=[]
    for d,k,e,l,a,b,pairs in E:
        good=set()
        for i,j in pairs:
            v=-G[d][i][k]-G[e][j][l];assert v>=0
            if v:positive.append(v)
            elif i in Q[d] and j in Q[e]:good.add((i,j))
        R.append((d,e,a,b,good))
    return Q,R,min(positive)
def graph(S,Q,R):
    V=sorted(S);ix={v:i for i,v in enumerate(V)};adj=[[] for v in V];counts=[]
    for d,e,a,b,good in R:
        count=0
        L={i:frozenset(j for x,j in good if x==i) for i in Q[d]}
        H={j:frozenset(i for i,y in good if y==j) for j in Q[e]}
        for i,j,t in V:
            w=(i+a,j+b,e)
            if t==d and w in ix:
                u,v=ix[i,j,t],ix[w];adj[u].append((v,L));adj[v].append((u,H));count+=1
        counts.append(count)
    mult=max([sum(v[2]==d for v in V) for d in range(3)]+counts)
    return V,adj,mult

def generate(V,adj,Q):
    """Fast exact proof-tree producer using masks over actual state IDs."""
    masks=[sum(1<<i for i in Q[v[2]]) for v in V]
    A=[[(j,tuple(sum(1<<x for x in L.get(i,())) for i in range(169))) for j,L in a] for a in adj]
    @lru_cache(maxsize=200000)
    def support(L,m):
        z=0
        while m:
            b=m&-m;m^=b;z|=L[b.bit_length()-1]
        return z
    def prop(dom,queue):
        while queue:
            i=queue.pop()
            for j,L in A[i]:
                y=dom[j]&support(L,dom[i])
                if not y:return False
                if y!=dom[j]:dom[j]=y;queue.append(j)
        return True
    n=0
    def dfs(dom,q):
        nonlocal n
        n+=1
        if not prop(dom,q):return None
        i=min((i for i,m in enumerate(dom) if m.bit_count()>1),key=lambda i:(dom[i].bit_count(),-len(A[i])),default=-1)
        if i<0:raise ValueError('patch is satisfiable')
        m=dom[i];children=[]
        while m:
            b=m&-m;m^=b;z=dom.copy();z[i]=b
            children.append([b.bit_length()-1,dfs(z,[i])])
        return [i,children]
    tree=dfs(masks,list(range(len(V))))
    return tree,n

def replay(V,adj,Q,tree):
    """Independent fixed-point propagation over sets; verify every branch."""
    @lru_cache(maxsize=200000)
    def union(L,dom):
        return frozenset().union(*(L[i] for i in dom))
    # hashable relation tuple and separate fixed-point worklist
    A=[[(j,tuple(L.get(i,frozenset()) for i in range(169))) for j,L in a] for a in adj]
    def closure(dom,q):
        q=set(q)
        while q:
            i=min(q);q.remove(i)
            for j,L in A[i]:
                z=dom[j]&union(L,dom[i])
                if not z:return False
                if z!=dom[j]:dom[j]=z;q.add(j)
        return True
    nodes=0
    def go(dom,q,t):
        nonlocal nodes
        nodes+=1
        good=closure(dom,q)
        if not good:
            assert t is None;return
        assert t is not None and isinstance(t,list) and len(t)==2
        i,children=t;assert 0<=i<len(dom) and len(dom[i])>1
        assert sorted(x[0] for x in children)==sorted(dom[i])
        for v,sub in children:
            d=dom.copy();d[i]=frozenset([v]);go(d,[i],sub)
    go([frozenset(Q[v[2]]) for v in V],list(range(len(V))),tree)
    return nodes

def main():
    a=argparse.ArgumentParser();a.add_argument('--dual',required=True);a.add_argument('--patch',required=True);a.add_argument('--output');a.add_argument('--proof');args=a.parse_args()
    c=json.loads(Path(args.dual).read_text());z=json.loads(Path(args.patch).read_text());S=set(map(tuple,z['patch']))
    P,E=tables();Q,R,delta=proof_model(P,E,c);V,A,mult=graph(S,Q,R)
    bound=F(3,7)+F(delta,c['D']*mult);assert str(bound)==z['bound']
    print('metric reconstruction and dual verified; patch',len(V),'multiplicity',mult,'bound',bound,flush=True)
    if args.proof:
        data=json.loads(Path(args.proof).read_text());assert data['patch']==[list(x) for x in V] and data['bound']==str(bound)
        n=replay(V,A,Q,data['tree']);assert n==data['nodes'];print('proof tree PASS',n,flush=True)
        # Delete one branch: independent checker must reject it.
        t=data['tree'];bad=[t[0],t[1][1:]]
        try:replay(V,A,Q,bad)
        except AssertionError:print('PASS missing branch rejected',flush=True)
        else:raise AssertionError('invalid proof accepted')
        return
    t,n=generate(V,A,Q);print('generated nodes',n,flush=True)
    with Path(args.output).open('x') as f:json.dump(dict(patch=V,bound=str(bound),nodes=n,tree=t),f)
if __name__=='__main__':main()
