"""Independent portable proof verifier for full 4.6.12 face certificate.
Standard library only. Reconstruct metric graph and all local state tables.
Exact sparse dynamic programming; no NumPy, LP, optimizer, or symmetry search."""
import argparse,json,itertools as I
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
from truncated_verify_patch import tables,N,patch
def verify(data):
    P,E=tables();d=data['dual'];c=data['certificate'];D=d['D'];A=d['alpha'];G=d['potential'];K=c['K']
    assert type(D)==type(K)==int and D>0 and D%12==0 and K>0 and F(sum(A),D)==F(3,7)
    assert len(A)==len(G)==3 and all(type(v)==int for v in A)
    S=[]
    for t,p in enumerate(P):
        assert len(G[t])==len(p)
        assert all(len(v)==4 and all(type(x)==int for x in v) for v in G[t])
        s=[D//12*(x&15).bit_count()-A[t]+sum(G[t][i]) for i,x in enumerate(p)]
        assert min(s)>=0;S.append(s)
    W={};types={}
    for t,(d0,k,e,l,x,y,pairs) in enumerate(E):
        key=(d0,e,x,y);rev=(e,d0,-x,-y)
        types[key]=(t,False,k,l);types[rev]=(t,True,l,k)
        for i,j in pairs:
            q=(t,i,j);assert q not in W
            v=-G[d0][i][k]-G[e][j][l];assert v>=0;W[q]=v
    potentials={}
    for t,i,j,w in c['weights']:
        q=(t,i,j);assert q in W and q not in potentials and type(w)==int
        potentials[q]=w
    # Representatives of the two three-square faces and the six-square face.
    # Geometry is checked below by following the actual metric edges.
    faces=[[(0,0,0),(0,0,1),(0,0,2)],[(0,0,0),(1,0,1),(0,1,2)],[(-1,0,0),(-1,0,2),(0,-1,1),(0,-1,0),(0,0,2),(0,0,1)]]
    counts=[Counter(),Counter()];square_counts=[Counter(),Counter()];mins=[];paths=0
    for s,f in enumerate(faces):
        group=int(s==2);sign=1 if s<2 else -1
        L=[];ports=[]
        for x,y in zip(f,f[1:]+f[:1]):
            q=(x[2],y[2],y[0]-x[0],y[1]-x[1]);t,rev,k,l=types[q]
            counts[group][t]+=1;square_counts[group][x[2]]+=1
            u=patch(x)[k];v=patch(y)[l]
            assert v in N(u) and u[:3]!=v[:3];ports.append((u,v))
            M=[[] for _ in P[x[2]]]
            for i,j in E[t][-1]:
                z=(t,i,j)
                if rev:i,j=j,i
                cost=K*(S[x[2]][i]+2*W[z])+sign*potentials.get(z,0)
                M[i].append((j,cost))
            L.append(M)
        for (u,v),(w,z) in zip(ports,ports[1:]+ports[:1]):
            assert v!=w and v[:3]==w[:3] and w in N(v)
        # Independently minimize all allowed closed walks, each possible start.
        best=None;number=0
        for start in range(len(L[0])):
            dist={start:0}
            for M in L:
                nxt={}
                for i,v in dist.items():
                    for j,w in M[i]:
                        q=v+w
                        if j not in nxt or q<nxt[j]:nxt[j]=q
                dist=nxt
                if not dist:break
            if start in dist:
                number+=1;v=dist[start];best=v if best is None else min(v,best)
        assert best is not None and number>0
        mins.append(best);paths+=number
    assert counts[0]==counts[1]==Counter(range(6))
    assert square_counts[0]==square_counts[1]==Counter({0:2,1:2,2:2})
    assert len(c['alpha'])==3 and all(type(x)==int for x in c['alpha'])
    assert all(a<=b for a,b in zip(c['alpha'],mins))
    bound=F(sum(A),D)+F(sum(c['alpha']),4*K*D)
    assert str(bound)==c['bound']
    return bound,mins,paths
def main():
    p=argparse.ArgumentParser();p.add_argument('--input',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    z=json.loads(Path(a.input).read_text());bound,mins,paths=verify(z)
    assert mins==z['certificate']['alpha']
    print('PASS exact independent sparse cycle replay',bound,mins,'closed-start states',paths,flush=True)
    # Raise one face constant strictly above its true minimum, and keep all
    # arithmetic internally consistent; it must fail a local inequality.
    bad=json.loads(json.dumps(z));bad['certificate']['alpha'][2]+=1
    bad['certificate']['bound']=str(bound+F(1,4*z['dual']['D']*z['certificate']['K']))
    try:verify(bad)
    except AssertionError:print('PASS false stronger inequality rejected',flush=True)
    else:raise AssertionError('corrupt certificate accepted')
    out=dict(status='PASS',bound=str(bound),mins=mins,closed_start_states=paths,mutation_rejected=True,scope='all face cycles, full graph bound via counting')
    with Path(a.output).open('x') as f:json.dump(out,f)
if __name__=='__main__':main()
