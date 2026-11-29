"""Independent replay of exact-one covering collision certificates.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Certify defect-covering inefficiency via original translates and exact arithmetic
optima-side-effects: own-state
"""
import argparse,json,itertools as I
from pathlib import Path
from fractions import Fraction as F
def rows(S,C):
    return [frozenset((x+a,y+b) for x,y in S) for a,b in C]
def impossible(S,C,anchor=(0,0)):
    R=rows(S,C);ones={anchor};zeros=set();history=[]
    # Synchronous set propagation, no dependency graph or discovery code.
    while True:
        assert not ones&zeros
        new0=set();new1=set()
        for r in R:
            n=len(r&ones)
            if n>1:return True,history
            if n==1:new0|=r-ones
            else:
                u=r-zeros
                if not u:return True,history
                if len(u)==1:new1|=u
        if new0&(new1|ones) or new1&zeros:return True,history
        a=ones|new1;b=zeros|new0
        if a==ones and b==zeros:return False,history
        ones,zeros=a,b;history.append([len(ones),len(zeros)])
def check(S,C):
    yes,H=impossible(S,C);assert yes and C and len(C)==len(set(C))
    # Deletion is discovery only; final independent replay is always complete.
    old=len(C);C=list(C)
    for t in list(C):
        D=[u for u in C if u!=t]
        if impossible(S,D)[0]:C=D
    yes,H=impossible(S,C);assert yes
    assert all(not impossible(S,[u for u in C if u!=t])[0] for t in C)
    # If every translated cover has >=1 selected site, conditioning on a
    # selected anchor makes at least one certified row have >=2.
    # p <= |C|*(|S|*p-1), hence p >= |C|/(|C|*|S|-1).
    m=len(S);k=len(C);f=F(k,k*m-1);assert f>F(1,m)
    return dict(original_rows=old,core=C,core_rows=k,shape_size=m,rounds=H,frequency=str(f),old_frequency=str(F(1,m)))
def main():
    p=argparse.ArgumentParser()
    for x in ('low','high','input','output'):p.add_argument('--'+x,required=True)
    a=p.parse_args();S=[list(map(tuple,json.loads(Path(f).read_text())['face_support'])) for f in (a.low,a.high)]
    assert list(map(len,S))==[155,215] and all(len(set(T))==len(T) for T in S)
    z=json.loads(Path(a.input).read_text());out=[]
    for k,r in enumerate(z['results'][:2]):
        assert r['status']=='CONTRADICTION' and r['layers']==[k] and r['anchor']==k
        C=[tuple(t) for j,t in r['used'] if j==k];assert len(C)==len(r['used'])
        out.append(check(S[k],C))
    # Negative controls: singleton and interval tile the line perfectly,
    # even with the selected anchor and all available translated constraints.
    assert not impossible([(0,0)],[(i,0) for i in range(-6,7)])[0]
    assert not impossible([(0,0),(2,0),(4,0)],[(i,0) for i in range(-12,13,2)])[0]
    assert all(not impossible(S[k],[])[0] for k in range(2))
    f,g=[F(r['frequency']) for r in out];mean=500000*f+250000*g
    b=F(18,43)+mean/(3*165*66220*2);assert b>F(20326168,48549193)
    result=dict(status='PASS',layers=out,mean=str(mean),bound=str(b),negative_controls=4)
    print(result,flush=True);Path(a.output).write_text(json.dumps(result))
if __name__=='__main__':main()
