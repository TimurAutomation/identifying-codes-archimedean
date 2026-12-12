"""Independent integer certificate and metric checks for rhombitrihexagonal identifying codes."""
from pathlib import Path
from itertools import product
from collections import deque
import hashlib,json,re,copy,argparse
P=Path(__file__).resolve().parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(p):return json.loads(p.read_text(encoding="utf-8-sig"))
def write(p,x):
    p.write_text(json.dumps(x,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
def corners(v):
    x,y,s,k=v
    return ((x,y),(x+1,y),(x,y+1)) if s==0 else ((x+1,y+1),(x+1,y),(x,y+1))
def adj(v,w):
    return v!=w and (v[:3]==w[:3] or (corners(v)[v[3]]==corners(w)[w[3]] and len(set(corners(v))&set(corners(w)))==2))
def shift(v,x,y):return (v[0]+x,v[1]+y,*v[2:])
# Reconstruct offsets from flags, not from copied Lean offset table.
OFF={}
for s,k in product(range(2),range(3)):
    v=(0,0,s,k)
    OFF[s,k]=[w for w in product(range(-1,2),range(-1,2),range(2),range(3)) if adj(v,w)]
    assert len(OFF[s,k])==4
def hood(v):return {v}|{shift(w,*v[:2]) for w in OFF[v[2:]]}
def pick(z,idx):return sum(((z>>j)&1)<<i for i,j in enumerate(idx))
def verify(d,metrics=True):
    assert d["tiling"]=="3.4.6.4" and d["density"]=="11/30" and d["radius"]==1
    ts=d["tables"];assert len(ts)==6 and all(len(t)==4096 and max(t)<=66 for t in ts)
    patches=d["patches"];assert len(patches)==5
    results=[]
    for i,p in enumerate(patches):
        vs=list(map(tuple,p["vertices"]));assert len(set(vs))==len(vs)
        assert p["case"]==i and len(p["rows"])==(6 if i<2 else 20)
        rs=[]
        for row in p["rows"]:
            a=row["mask"];assert 0<a<2**len(vs)
            v=tuple(row["v"]);w=tuple(row["w"]) if row["w"] is not None else None
            assert v[2] in (0,1) and v[3] in (0,1,2)
            if w is not None:assert w!=v and w[2] in (0,1) and w[3] in (0,1,2)
            target=hood(v) if w is None else hood(v)^hood(w)
            assert target and target<={v for j,v in enumerate(vs) if a>>j&1}
            rs.append(a)
        if i>=2:
            j=i-2
            offs=[(0,0),(-1,0),(0,-1)]
            expected_l=list(map(tuple,patches[0]["vertices"]))
            expected_r=[shift(v,*offs[j]) for v in map(tuple,patches[1]["vertices"])]
            assert [vs[k] for k in p["l"]]==expected_l
            assert [vs[k] for k in p["r"]]==expected_r
        n=0;worst=None
        for z in range(2**len(vs)):
            if not all(z&a for a in rs):continue
            n+=1
            if i<2:
                score=60*(z&7).bit_count()+sum(ts[3*i+j][z] for j in range(3))
                assert score>=66,(i,z,score)
                worst=score if worst is None else min(worst,score)
            else:
                score=ts[i-2][pick(z,p["l"])]+ts[i+1][pick(z,p["r"])]
                assert score<=0,(i,z,score)
                worst=score if worst is None else max(worst,score)
        assert n==(3240 if i<2 else 165648) and worst==(66 if i<2 else 0)
        results.append({"case":i,"admissible":n,"extremum":worst})
    words=set(map(tuple,d["period"]["selected"]))
    assert d["period"]["shape"]==[2,5] and len(words)==22
    tile=list(product(range(2),range(5),range(2),range(3)));assert words<=set(tile)
    def sig(v):return {w for w in hood(v) if (w[0]%2,w[1]%5,*w[2:]) in words}
    count=0
    for v in tile:
        a=sig(v);assert a
        for x,y,s,k in product(range(-2,3),range(-2,3),range(2),range(3)):
            w=(v[0]+x,v[1]+y,s,k)
            if v!=w:assert a!=sig(w),(v,w);count+=1
    assert count==8940
    if not metrics:return results
    # Finite metric statements invoked in the reader section.
    def ball(v,r):
        visited={v};front={v}
        for _ in range(r):
            front=set().union(*(hood(w) for w in front))-visited
            visited|=front
            if not front:break
        return visited
    dirs=[(1,0),(0,1),(1,1),(-1,0),(0,-1),(-1,-1)]
    pot=[[2,1,2,0,0,1],[2,2,1,0,1,0],[3,2,2,0,1,1],[0,1,0,2,2,1],[0,0,1,2,1,2],[0,1,1,3,2,2]]
    for s,k in OFF:
        for w in OFF[s,k]:
            for (a,b),ps in zip(dirs,pot):
                assert 3*(a*w[0]+b*w[1])-ps[3*w[2]+w[3]]+ps[3*s+k]<=1
    assert all((x,y,0,0) in ball((0,0,0,0),3) for x,y in [(1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1)])
    for s,k in OFF:
        b=ball((0,0,s,k),6)
        assert all((x,y,t,l) in b for x,y in [(0,0),(1,0),(0,1)] for t,l in OFF)
    for v in tile:assert set(tile)<=ball(v,27)
    masks=[[sum(1<<k for k in range(3) if (x,y,s,k) in words) for x,s in product(range(2),range(2))] for y in range(5)]
    assert masks==[[2,1,2,1],[2,2,2,2],[1,4,1,6],[5,4,1,4],[4,1,4,1]]
    return {"local_cases":results,"admissible_stars":6480,"admissible_adjacent_pairs":496944,"table_entries":24576,"period_selected":len(words),"period_masks":masks,"near_pairs":count,"metric_facet_edges":144,"within_period_pairs":3600,"scope":"finite check + exact metric assertions, not a standalone infinite proof"}

if __name__=="__main__":
    a=argparse.ArgumentParser()
    a.add_argument("--input",type=Path,default=P/"rhomb-certificate.json")
    args=a.parse_args()
    print(json.dumps(verify(load(args.input)),ensure_ascii=False))
