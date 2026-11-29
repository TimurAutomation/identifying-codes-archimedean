"""Scalar original-coordinate witness replay, no discovery solver/clauses.
Checks a finite local assignment, not a global code or a universal bound.
optima-kind: runtime
optima-owner: open-math-lab
optima-purpose: Exact M07 finite hex witness replay
optima-side-effects: own-state
"""
import argparse,json,zipfile,hashlib
from pathlib import Path
from fractions import Fraction as F
from r017_hex_prior_palette import F0,D,move,face,incident,ordered,rotate

def hood(v):
    x,y=v
    return frozenset((v,(x-1,y),(x+1,y),(x,y+1-2*((x+y)%2))))

def verify(p,d):
    P=[tuple(v) for v in p['patch']]
    S=[tuple(v) for v in p['sites']]
    assert P and len(set(P))==len(P) and all((x+y)%2==0 for x,y in P)
    assert S==sorted(set(S))
    Q=sorted({v for t in [(0,0),*D] for v in face(t)})
    G={move(v,t) for v in Q for t in [(0,0),*D]}
    assert len(Q)==24 and len(G)==54
    assert set(S)=={move(v,t) for v in G for t in P}
    ids=p['witness']; assert len(set(ids))==len(ids) and all(type(i)==int and 1<=i<=len(S) for i in ids)
    B={S[i-1] for i in ids}; T=set(S)
    # All original domination and distance <=2 separation obligations supported in T.
    vertices={u for v in S for u in hood(v)}
    rows=set()
    for v in vertices:
        H=hood(v)
        if H<=T: rows.add(H)
        for u in {a for b in H for a in hood(b)}-{v}:
            row=H^hood(u)
            if row<=T: rows.add(row)
    assert rows and all(B&r for r in rows), 'original graph constraint violated'
    den=d['den']; assert den==66220
    rule={int(k):v for k,v in d['rule'].items()}
    phi={int(k):v for k,v in d['phi'].items()}
    req={int(k):v for k,v in d['requests'].items()}
    assert all(type(v)==int for table in (rule,phi,req) for v in table.values())
    rotations=[Q]
    for _ in range(5):rotations.append([rotate(v) for v in rotations[-1]])
    b0=[v for v in Q if move(v,(1,1)) in Q]
    assert all(set(r)==set(Q) for r in rotations) and len(b0)==16
    def word(coords,t):
        assert all(move(v,t) in T for v in coords)
        return sum(1<<i for i,v in enumerate(coords) if move(v,t) in B)
    Z=[]
    for t in P:
        h=0;e=0
        for v in F0:
            w=word(ordered(v,F0),t)
            h+=rule.get(w,0)+den*(55*(w&1)-23)
            e-=sum(rule.get(word(ordered(v,f),t),0) for f in incident(v))
        for j,r in enumerate(rotations):
            h+=phi.get(word([r[Q.index(v)] for v in b0],t),0)
            h+=req.get(word(r,t),0)-req.get(word(rotations[(j+3)%6],move(t,D[j])),0)
        Z.append(3*(h-9240)+e)
    assert 0<=min(Z) and max(Z)<p['cut'], 'charge outside target'
    if p.get('status')=='EXACT_LOCAL_WITNESS':
        assert sum(Z)<p['cut'] and sum(Z)==p['actual_sum'] and max(Z)==p['max_charge'], 'weighted sum mismatch'
    return dict(status='LOCAL_WITNESS_PASS',patch=len(P),sites=len(S),selected=len(B),original_rows=len(rows),min_charge=min(Z),max_charge=max(Z),sum_charge=sum(Z),cut=p['cut'],target_if_unsat=str(F(18,43)+F(p['cut'],3*165*den*2*len(P))))

def main():
    a=argparse.ArgumentParser()
    a.add_argument('--archive',required=True);a.add_argument('--proof',required=True);a.add_argument('--output',required=True)
    p=a.parse_args();raw=Path(p.proof).read_bytes();w=json.loads(raw);assert w['status'] in ('LOCAL_WITNESS','EXACT_LOCAL_WITNESS')
    with zipfile.ZipFile(p.archive) as z:
        d=json.loads(z.read(next(n for n in z.namelist() if n.endswith('/equality/dual18.json'))))
    r=verify(w,d);r['witness_sha256']=hashlib.sha256(raw).hexdigest()
    # Reject empty code and invalid duplicate witness index rather than accept a vacuous check.
    mutations=[dict(w,witness=[]),dict(w,witness=w['witness']+w['witness'][:1])]
    if w['status']=='EXACT_LOCAL_WITNESS':mutations.append(dict(w,actual_sum=w['actual_sum']-1))
    for mutation in mutations:
        try:verify(mutation,d)
        except AssertionError:pass
        else:raise AssertionError('negative mutation accepted')
    r['negative_controls']=len(mutations)
    print(json.dumps(r),flush=True)
    with Path(p.output).open('x') as f:json.dump(r,f,indent=2)
if __name__=='__main__':main()
