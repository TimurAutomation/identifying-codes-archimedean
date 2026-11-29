"""Independent certificate of graph growth: edge potentials on each facet.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Independent quotient metric and all-radius boundary proof replay
optima-side-effects: own-state
"""
import argparse,itertools as I,json,copy
from fractions import Fraction as F
from pathlib import Path
from collections import deque
from grid import closed
from truncated import N as tr
from snub_square_pilot import N as sn
from r016_verify_skew import hn
def model(g):
    if g=='rhomb':N=closed;T=list(I.product(range(2),range(3)))
    elif g=='truncated':N=tr;T=list(I.product(range(3),range(2),range(2)))
    elif g=='hex':N=hn;T=[(0,),(1,)]
    else:N=sn;T=list(I.product(range(2),repeat=2))
    def vertex(x,y,i):
        t=T[i]
        return (2*x+t[0],2*y+t[1]) if g=='snub' else (x,y,*t)
    def coord(v):
        if g=='snub':return v[0]//2,v[1]//2,T.index((v[0]%2,v[1]%2))
        return v[0],v[1],T.index(v[2:])
    E=[]
    for i in range(len(T)):
        v=vertex(0,0,i);E.append([coord(w) for w in N(v) if w!=v])
    assert all((-a,-b,i) in E[j] for i,e in enumerate(E) for a,b,j in e)
    return E
def check(z):
    E=model(z['grid']);q=len(E);assert q==z['types']
    H=[tuple(map(F,v)) for v in z['polygon']];assert len(H)==len(set(H))==len(z['hull_walks'])
    assert len(H)>=3 and set(H)=={(-x,-y) for x,y in H}
    W=[];L=[];potentials=[]
    for v,path in zip(H,z['hull_walks']):
        assert path and path[0][0]==path[-1][3]
        assert all(a[3]==b[0] for a,b in zip(path,path[1:]))
        assert all((dx,dy,j) in E[i] for i,dx,dy,j in path)
        a=sum(t[1] for t in path);b=sum(t[2] for t in path)
        assert v==(F(a,len(path)),F(b,len(path)))
        W.append((a,b,len(path),path[0][0]))
    for u,v in zip(H,H[1:]+H[:1]):
        a=v[1]-u[1];b=u[0]-v[0];d=a*u[0]+b*u[1];assert d>0
        a/=d;b/=d
        assert all(a*x+b*y<=1 for x,y in H)
        # No simple cycle enumeration. h[j]>=h[i]+a*dx+b*dy-1.
        # Summing on every quotient cycle proves its velocity inside facet.
        h=[F(0)]*q
        for _ in range(q-1):
            k=h.copy()
            for i,e in enumerate(E):
                for x,y,j in e:k[j]=max(k[j],h[i]+a*x+b*y-1)
            h=k
        assert all(h[j]>=h[i]+a*x+b*y-1 for i,e in enumerate(E) for x,y,j in e)
        L.append((a,b));potentials.append(h)
    # For ANY walk, displacement gauge <= length + max potential range.
    err=max(max(h)-min(h) for h in potentials)
    assert err<=F(z['upper_error'])
    area=sum(u[0]*v[1]-u[1]*v[0] for u,v in zip(H,H[1:]+H[:1]))/2
    assert area==F(z['area']) and q*area==F(z['leading_ball_coefficient'])
    # Reconstruct paths for rounding remainders and all connector types;
    # use rectangular supersets of half-open fundamental parallelograms
    # only after checking exact determinant inequalities.
    needed=set()
    for (a,b,_,_),(c,d,_,_) in zip(W,W[1:]+W[:1]):
        det=a*d-b*c;assert det>0
        for x in range(min(0,a)+min(0,c),max(0,a)+max(0,c)+1):
            for y in range(min(0,b)+min(0,d),max(0,b)+max(0,d)+1):
                if 0<=d*x-c*y<=det and 0<=a*y-b*x<=det:needed.add((x,y))
    assert len(needed)==z['remainder_points']
    T={(x,y,j) for x,y in needed|{(0,0),(1,0),(0,1),(-1,0),(0,-1)} for j in range(q)}
    D={(0,0,0):0};todo=deque(D)
    while T-D.keys() and todo:
        x,y,i=todo.popleft()
        assert D[x,y,i]<=z['inner_error']+10
        for a,b,j in E[i]:
            v=x+a,y+b,j
            if v not in D:D[v]=D[x,y,i]+1;todo.append(v)
    assert T<=D.keys()
    inner=max(2*(D[0,0,i]+D[0,0,j]) for (_,_,_,i),(_,_,_,j) in zip(W,W[1:]+W[:1]))+max(D[x,y,j] for x,y in needed for j in range(q))+max(D[0,0,j] for j in range(q))
    assert inner==z['inner_error']
    return dict(grid=z['grid'],types=q,facets=len(L),upper_error=str(err),inner_error=inner,leading_ball_coefficient=str(q*area),potentials=[[str(x) for x in h] for h in potentials])
def main():
    p=argparse.ArgumentParser();p.add_argument('--input',required=True);p.add_argument('--output',required=True);a=p.parse_args();out=[]
    for z in json.loads(Path(a.input).read_text()):
        r=check(z);bad=copy.deepcopy(z);bad['hull_walks'][0][0][1]+=1
        try:check(bad)
        except AssertionError:pass
        else:raise AssertionError('bad walk accepted')
        bad=copy.deepcopy(z);bad['polygon'][0][0]='0'
        try:check(bad)
        except AssertionError:pass
        else:raise AssertionError('bad vertex accepted')
        r['negative_controls']=2;out.append(r);print({k:v for k,v in r.items() if k!='potentials'},flush=True)
    Path(a.output).write_text(json.dumps(out))
if __name__=='__main__':main()
