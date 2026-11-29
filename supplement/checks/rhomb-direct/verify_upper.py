"""Standalone lifted upper construction check using independent adjacency."""
import json,itertools as I,argparse
from pathlib import Path
from verify_direct import N
def check(data):
    a,b,h=data['a'],data['b'],data['h'];C=set(map(tuple,data['code']))
    V=set(I.product(range(a),range(b),range(2),range(3)))
    assert C<=V and len(C)==len(data['code'])
    def wrap(v):
        i,j,s,k=v;q,r=divmod(j,b);return ((i-q*h)%a,r,s,k)
    def sig(v):return {w for w in N(v) if wrap(w) in C}
    for v in V:
        z=sig(v)
        if not z:return False
        for w in set().union(*(N(x) for x in N(v)))-{v}:
            if z==sig(w):return False
    return True
if __name__=='__main__':
    from fractions import Fraction
    a=argparse.ArgumentParser();a.add_argument('witness');args=a.parse_args()
    d=json.loads(Path(args.witness).read_text());assert check(d)
    print('upper',Fraction(len(d['code']),6*d['a']*d['b']))
    broken=dict(d,code=d['code'][:-1]);assert not check(broken);print('PASS deletion rejected')
