"""Check the newly explicit geometric model, exact claims and package consistency."""
import json,hashlib,re,itertools as I,subprocess,sys
from pathlib import Path
from fractions import Fraction as F
P=Path(__file__).resolve().parent.parent
# Q(sqrt(3)), stored as integer coefficients for coordinates scaled by two.
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def minus(a,b):return tuple(x-y for x,y in zip(a,b))
def prod(a,b):return (a[0]*b[0]+3*a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def dot(v,w):return plus(prod(v[:2],w[:2]),prod(v[2:],w[2:]))
def det(v,w):return minus(prod(v[:2],w[2:]),prod(v[2:],w[:2]))
V={(0,0):(0,0,0,0),(1,0):(1,0,0,-1),(0,1):(1,0,0,1),(1,1):(2,0,0,0)}
def point(x,y):
 a,r=divmod(x,2);b,s=divmod(y,2)
 return plus(V[r,s],(a+b,a+b,b-a,b-a))
def sign(z):
 a,b=z
 if a==0:return (b>0)-(b<0)
 if b==0:return (a>0)-(a<0)
 if a*b>0:return (a>0)-(a<0)
 return ((a>0)-(a<0))*((a*a>3*b*b)-(a*a<3*b*b))
def main():
 for x,y in I.product(range(2),repeat=2):
  Q=[point(x,y),point(x+1,y),point(x+1,y+1),point(x,y+1)]
  E=[minus(Q[(i+1)%4],Q[i]) for i in range(4)]
  assert all(dot(e,e)==(4,0) for e in E)
  assert all(sign(det(E[i],E[(i+1)%4]))>0 for i in range(4))
  if (x+y)%2:assert all(dot(E[i],E[(i+1)%4])==(0,0) for i in range(4))
  else:
   d=minus(Q[2],Q[0]) if y%2==0 else minus(Q[3],Q[1]);assert dot(d,d)==(4,0)
  assert len(set(Q))==4
 # At every vertex four convex sectors appear in the original cyclic order.
 for x,y in I.product(range(2),repeat=2):
  u=point(x,y);e=[minus(point(x+a,y+b),u) for a,b in [(1,0),(0,1),(-1,0),(0,-1)]]
  assert all(sign(det(e[i],e[(i+1)%4]))>0 for i in range(4))
 # Exact arithmetic used in the paper.
 assert F(132,60*6)==F(11,30)
 assert F(3181818181817,10**13)+F(4*10**11,125*2*10**13)==F(3183418181817,10**13)
 assert F(209426066357,486864000000)+(F(10**8,17)+F(4*10**8,20)+F(5*10**8,25))/1947456000000==F(3560438128069,8276688000000)
 assert F(18,43)+(500000*F(6,929)+250000*F(9,1934))/(3*165*66220*2)==F(41094989009,98155651209)
 m=json.loads((P/'supplement/manifest.json').read_text());ids=[e['id'] for e in m['entries']];assert len(ids)==len(set(ids))
 dependencies={}
 for e in m['entries']:
  for n,h in e['files'].items():
   f=P/'supplement/checks'/e['id']/n;assert hashlib.sha256(f.read_bytes()).hexdigest()==h
   if n.startswith('evidence/') and n.endswith(('.json','.cnf','.drat')):
    dependencies.setdefault(n,set()).add(h)
 assert all(len(x)==1 for x in dependencies.values()),[n for n,h in dependencies.items() if len(h)>1]
 # The verifier must refuse a disabled-assertion invocation before parsing inputs.
 q=subprocess.run([sys.executable,'-O',str(P/'supplement/verify.py'),'--group','rhomb'],capture_output=True,text=True)
 assert q.returncode!=0 and 'requires assertions' in q.stderr
 s=(P/'paper.tex').read_text(encoding='utf-8')
 refs=set(re.findall(r'\\bibitem\{([^}]+)\}',s));used={x for group in re.findall(r'\\cite\{([^}]+)\}',s) for x in group.split(',')}
 assert refs==used
 labels=set(re.findall(r'\\label\{([^}]+)\}',s));assert set(re.findall(r'\\(?:eqref|ref)\{([^}]+)\}',s))<=labels
 print('PASS: 4 exact snub embeddings; 4 exact fractions; manifest data consistency',len(dependencies),'data files; optimized Python rejected; references and labels match')
if __name__=='__main__':main()
