// Independent native RUP checker. Fail closed on any non-RUP addition.
// Clause deletion is exact modulo literal order. No SAT solver dependency.
use std::{collections::HashMap,fs::File,io::{BufRead,BufReader},env};
fn ix(x:i32)->usize{2*x.unsigned_abs() as usize+(x<0) as usize}
struct Db{n:usize,c:Vec<Vec<i32>>,live:Vec<bool>,w:Vec<Vec<usize>>,keys:HashMap<Vec<i32>,Vec<usize>>,units:Vec<usize>,empty:usize,a:Vec<i8>,trail:Vec<i32>}
impl Db{
 fn new(n:usize)->Self{Self{n,c:vec![],live:vec![],w:vec![vec![];2*n+2],keys:HashMap::new(),units:vec![],empty:0,a:vec![0;n+1],trail:vec![]}}
 fn key(&self,c:&[i32])->Vec<i32>{let mut k=c.to_vec();assert!(k.iter().all(|x|*x!=0&&x.unsigned_abs() as usize<=self.n));k.sort_unstable();k.dedup();k}
 fn add(&mut self,c:Vec<i32>){
 let k=self.key(&c);let id=self.c.len();self.keys.entry(k.clone()).or_default().push(id);self.live.push(true);
 if k.len()==0{self.empty+=1}else if k.len()==1{self.units.push(id)}else{self.w[ix(k[0])].push(id);self.w[ix(k[1])].push(id)}self.c.push(k);
 }
 fn del(&mut self,c:&[i32]){let k=self.key(c);if let Some(ids)=self.keys.get_mut(&k){if let Some(i)=ids.pop(){assert!(self.live[i]);self.live[i]=false;if k.is_empty(){self.empty-=1}}}}
 fn val(&self,x:i32)->i8{self.a[x.unsigned_abs() as usize]*if x>0{1}else{-1}}
 fn put(&mut self,x:i32)->bool{let v=self.val(x);if v<0{return false}if v==0{self.a[x.unsigned_abs() as usize]=if x>0{1}else{-1};self.trail.push(x)}true}
 fn prop(&mut self,c:&[i32])->bool{
 if self.empty>0{return true}
 for &x in c{if !self.put(-x){return true}}
 for j in 0..self.units.len(){let i=self.units[j];if self.live[i]&&!self.put(self.c[i][0]){return true}}
 let mut pos=0;
 while pos<self.trail.len(){
 let f=-self.trail[pos];pos+=1;let k=ix(f);let mut ws=std::mem::take(&mut self.w[k]);let mut j=0;
 while j<ws.len(){
 let id=ws[j];if !self.live[id]{ws.swap_remove(j);continue}
 let c=&self.c[id];let p=if c[0]==f{0}else{assert_eq!(c[1],f);1};let other=c[1-p];
 if self.val(other)>0{j+=1;continue}
 let r=(2..c.len()).find(|&z|self.val(c[z])>=0);
 if let Some(z)=r{let x=c[z];self.c[id].swap(p,z);self.w[ix(x)].push(id);ws.swap_remove(j);continue}
 if !self.put(other){self.w[k]=ws;return true}
 j+=1;
 }
 self.w[k]=ws;
 }
 false
 }
 fn rup(&mut self,c:&[i32])->bool{assert!(self.trail.is_empty());self.key(c);let r=self.prop(c);for x in self.trail.drain(..){self.a[x.unsigned_abs() as usize]=0}r}
}
fn clause(s:&str)->Vec<i32>{let mut q:Vec<i32>=s.split_whitespace().map(|x|x.parse().unwrap()).collect();assert_eq!(q.pop(),Some(0));assert!(!q.contains(&0));q}
fn main(){
 let a:Vec<String>=env::args().collect();assert_eq!(a.len(),3);
 let mut d=Db::new(2);d.add(vec![1,2]);assert!(!d.rup(&[]));d.add(vec![-1]);d.add(vec![-2]);assert!(d.rup(&[]));
 let mut db=None;let mut expected=0;let mut count=0;
 for line in BufReader::new(File::open(&a[1]).unwrap()).lines(){let l=line.unwrap();let s=l.trim();if s.is_empty()||s.starts_with('c'){continue}if s.starts_with('p'){assert!(db.is_none());let q:Vec<_>=s.split_whitespace().collect();assert_eq!(q[1],"cnf");db=Some(Db::new(q[2].parse().unwrap()));expected=q[3].parse::<usize>().unwrap()}else{db.as_mut().unwrap().add(clause(s));count+=1}}
 assert_eq!(count,expected);let mut db=db.unwrap();let(mut add,mut del)=(0,0);
 for (j,line) in BufReader::new(File::open(&a[2]).unwrap()).lines().enumerate(){let l=line.unwrap();let s=l.trim();if s.is_empty()||s.starts_with('c'){continue}if let Some(z)=s.strip_prefix("d "){db.del(&clause(z));del+=1;continue}let c=clause(s);assert!(db.rup(&c),"non-RUP at line {}",j+1);add+=1;if c.is_empty(){println!("PASS RUP {} deletions {} line {}",add,del,j+1);return}db.add(c);if add%10000==0{println!("checked {}",add)}}
 panic!("no checked empty clause")
}
