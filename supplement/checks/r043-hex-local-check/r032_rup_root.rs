// Independent RUP-only checker, retaining all clauses and derived root facts.
// Ignoring deletion is sound for RUP (not generally for RAT).
use std::{env,fs::File,io::{BufRead,BufReader}};
fn ix(x:i32)->usize{2*x.unsigned_abs() as usize+usize::from(x<0)}
struct Db{n:usize,c:Vec<Vec<i32>>,w:Vec<Vec<usize>>,a:Vec<i8>,trail:Vec<i32>,root:usize,unsat:bool}
impl Db{
 fn new(n:usize)->Self{Self{n,c:vec![],w:vec![vec![];2*n+2],a:vec![0;n+1],trail:vec![],root:0,unsat:false}}
 fn val(&self,x:i32)->i8{self.a[x.unsigned_abs() as usize]*if x>0{1}else{-1}}
 fn put(&mut self,x:i32)->bool{match self.val(x){-1=>false,0=>{self.a[x.unsigned_abs() as usize]=if x>0{1}else{-1};self.trail.push(x);true},_=>true}}
 fn propagate(&mut self,mut pos:usize)->bool{
  while pos<self.trail.len(){
   let f=-self.trail[pos];pos+=1;let k=ix(f);let mut ws=std::mem::take(&mut self.w[k]);let mut j=0;
   while j<ws.len(){
    let id=ws[j];let c=&self.c[id];let p=if c[0]==f{0}else{assert_eq!(c[1],f);1};let other=c[1-p];
    if self.val(other)>0{j+=1;continue}
    if let Some(z)=(2..c.len()).find(|&z|self.val(c[z])>=0){let x=c[z];self.c[id].swap(p,z);self.w[ix(x)].push(id);ws.swap_remove(j);continue}
    if !self.put(other){self.w[k]=ws;return false}j+=1;
   }
   self.w[k]=ws;
  }
  true
 }
 fn normal(&self,mut c:Vec<i32>)->Vec<i32>{assert!(c.iter().all(|x|*x!=0&&x.unsigned_abs() as usize<=self.n));c.sort_unstable();c.dedup();c}
 fn add(&mut self,c:Vec<i32>){
  assert_eq!(self.root,self.trail.len());
  let c=self.normal(c);
  if self.unsat||c.iter().any(|&x|self.val(x)>0){return}
  let c:Vec<i32>=c.into_iter().filter(|&x|self.val(x)==0).collect();
  if c.is_empty(){self.unsat=true;return}
  if c.len()==1{let pos=self.root;assert!(self.put(c[0]));self.unsat=!self.propagate(pos);self.root=self.trail.len();return}
  let id=self.c.len();self.w[ix(c[0])].push(id);self.w[ix(c[1])].push(id);self.c.push(c);
 }
 fn rup(&mut self,c:&[i32])->bool{
  assert_eq!(self.root,self.trail.len());assert!(c.iter().all(|x|*x!=0&&x.unsigned_abs() as usize<=self.n));
  if self.unsat{return true}
  let mut contrad=false;
  for &x in c{if !self.put(-x){contrad=true;break}}
  if !contrad{contrad=!self.propagate(self.root)}
  for x in self.trail.drain(self.root..){self.a[x.unsigned_abs() as usize]=0}
  contrad
 }
}
fn clause(s:&str)->Vec<i32>{let mut q:Vec<i32>=s.split_whitespace().map(|x|x.parse().unwrap()).collect();assert_eq!(q.pop(),Some(0));assert!(!q.contains(&0));q}
fn main(){
 let a:Vec<String>=env::args().collect();assert_eq!(a.len(),3);let(mut db,mut expected,mut count)=(None,0,0);
 for l in BufReader::new(File::open(&a[1]).unwrap()).lines(){let l=l.unwrap();let s=l.trim();if s.is_empty()||s.starts_with('c'){continue}if s.starts_with('p'){assert!(db.is_none());let q:Vec<_>=s.split_whitespace().collect();assert_eq!(q[1],"cnf");db=Some(Db::new(q[2].parse().unwrap()));expected=q[3].parse::<usize>().unwrap()}else{db.as_mut().unwrap().add(clause(s));count+=1}}
 assert_eq!(expected,count);let mut db=db.unwrap();let(mut add,mut del)=(0,0);
 for (j,l) in BufReader::new(File::open(&a[2]).unwrap()).lines().enumerate(){let l=l.unwrap();let s=l.trim();if s.is_empty()||s.starts_with('c'){continue}
  if let Some(z)=s.strip_prefix("d "){db.normal(clause(z));del+=1;continue}
  let c=clause(s);assert!(db.rup(&c),"non-RUP at line {}",j+1);add+=1;
  if c.is_empty(){println!("PASS RUP {} deletions {} line {}",add,del,j+1);return}
  db.add(c);if add%10000==0{println!("checked {} root {}",add,db.root)}
 }
 panic!("no checked empty clause")
}
