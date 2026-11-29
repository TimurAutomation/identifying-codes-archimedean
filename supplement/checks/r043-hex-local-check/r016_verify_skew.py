"""Independent verifier for skew family potential certificates.
Rebuild lifted adjacency using alternate coordinate rules. Validate every
original row is implied by minimal rows and all legal word transitions."""
import argparse,json,itertools as I
from pathlib import Path
from fractions import Fraction as F
from snub_square_pilot import N as sn
from functools import lru_cache
@lru_cache(None)
def hn(v):
    def corner(v):
        x,y,s=v
        return {(x+1,y),(x,y+1),(x+s,y+s)}
    x,y,s=v;S=corner(v)
    return {u for u in I.product(range(x-1,x+2),range(y-1,y+2),range(2)) if u==v or len(S&corner(u))==2}
def verify(z,expected_target=None):
    w=z['word_width'];a,b=z['phase'];N=hn if z['grid']=='hex' else sn
    V=[(0,0,s) for s in range(2)] if w==2 else list(I.product(range(2),repeat=2))
    def encode(v):
        if w==2:x,y,s=v;return a*x+b*y,s
        x,y=v;i,r=divmod(x,2);j,s=divmod(y,2);return a*i+b*j,2*r+s
    R=set()
    for v in V:
        n=N(v)
        for r in [n]+[n^N(u) for u in set().union(*(N(x) for x in n))-{v}]:
            P=set(map(encode,r));lo=min(x for x,i in P);R.add(sum(1<<(w*(x-lo)+i) for x,i in P))
    assert sorted(R)==z['rows']
    M=z['minimal_rows'];assert set(M)<=R
    assert all(any(any((s<<(w*i))&r==s<<(w*i) for i in range((r.bit_length()-s.bit_length())//w+1)) for s in M) for r in R)
    Q=z['suffixes'];assert Q==sorted({r>>(w*i) for r in M for i in range(1,(r.bit_length()+w-1)//w)})
    S=[int(s) for s in z['state_table']];assert S[0]==0 and len(S)==len(set(S))==z['states']
    h=z['result']['potential'];assert len(h)==len(S) and all(type(x)==int for x in h)
    D=F(z['result']['target'])*w;assert D==w*(F('53/126' if w==2 else '9/28') if expected_target is None else F(expected_target))
    lookup={s:i for i,s in enumerate(S)};qi={r:i for i,r in enumerate(Q)}
    # Direct clause sets; cache independent canonical suffix sets.
    from functools import lru_cache
    @lru_cache(None)
    def canon(U):
        return sum(1<<qi[r] for r in U if not any(s!=r and s&r==s for s in U))
    base=[]
    for word in range(1<<w):
        A={r for r in M if not r&word}
        base.append(None if any(r>>w==0 for r in A) else {r>>w for r in A})
    edges=0;words=0;mint=None
    for i,s in enumerate(S):
        L=[];v=s
        while v:
            k=(v&-v).bit_length()-1;v&=v-1;L.append(Q[k])
        T=set()
        for word,B in enumerate(base):
            if B is None:continue
            X={r for r in L if not r&word}
            if any(r>>w==0 for r in X):continue
            j=lookup[canon(frozenset(B|{r>>w for r in X}))]
            slack=h[i]+D.denominator*word.bit_count()-D.numerator-h[j]
            assert slack>=0;mint=slack if mint is None else min(mint,slack);words+=1;T.add(j)
        edges+=len(T)
    assert edges==z['edges']
    return dict(grid=z['grid'],phase=z['phase'],states=len(S),edges=edges,all_word_transitions=words,bound=z['result']['target'],minimum_slack=mint)
def main():
    p=argparse.ArgumentParser();p.add_argument('--inputs',nargs='+',required=True);p.add_argument('--output',required=True);a=p.parse_args()
    out=[]
    for f in a.inputs:
        for z in json.loads(Path(f).read_text()):
            if z.get('result',{}).get('status')=='CERTIFIED':
                r=verify(z);out.append(r);print(r,flush=True)
    with Path(a.output).open('x') as f:json.dump(out,f)
if __name__=='__main__':main()
