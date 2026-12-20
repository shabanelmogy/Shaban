// Independent audit experiment. No application, database, network or production settings.
'use strict';
const assert = require('node:assert/strict');
const fs = require('node:fs');
const path = require('node:path');
const S = 1000000n, CENT = 10000n;
function dec(x) {
  const s = String(x);
  if (!/^-?\d+(\.\d{1,6})?$/.test(s)) throw Error('precision');
  const [whole, part = ''] = s.replace('-', '').split('.');
  return (s.startsWith('-') ? -1n : 1n) * (BigInt(whole)*S + BigInt(part.padEnd(6,'0')));
}
function fmt(x) {
  if (typeof x !== 'bigint') return String(x);
  if (x < 0n) return '-' + fmt(-x);
  return (x/S + '.' + String(x%S).padStart(6,'0')).replace(/\.?0+$/, '');
}
function div(a,b) {
  if (b <= 0n) throw Error('denominator');
  return a < 0n ? -div(-a,b) : (2n*a+b)/(2n*b);
}
const sum = a => a.reduce((x,y) => x+y,0n);
// Largest remainder by weight, input ordered by stable receipt-line key.
function allocate(amount,weights) {
  const total = sum(weights);
  if (amount < 0n || amount % CENT || total <= 0n || weights.some(w => w<0n)) throw Error('basis');
  const numer = weights.map(w => amount/CENT*w);
  const result = numer.map(n => n/total);
  const order = numer.map((n,i) => ({i,r:n%total})).sort((a,b) =>
    a.r === b.r ? a.i-b.i : a.r>b.r ? -1 : 1);
  const spare = amount/CENT-sum(result);
  for (let i=0; i<spare; i++) result[order[i].i]++;
  return result.map(x => x*CENT);
}
const row = (id,kind,q,v=0,opts={}) => ({
  company:1007, branch:10, item:61, day:id, id, kind, q:dec(q), v:dec(v), ...opts
});
const receive = (id,q,v,opts) => row(id,'receipt',q,v,opts);
const issue = (id,q,opts) => row(id,'issue',q,0,{job:21,...opts});
const transfer = (id,q) => row(id,'transfer',q,0,{to:11});
const returned = (id,q,ref) => row(id,'job-return',q,0,{ref,job:21});
const bill = (id,q,net,ref,tax=0) => row(id,'bill',q,net,{ref,tax:dec(tax)});
const scope = e => [e.company,e.branch,e.item].join('/');
const key = (e,id=e.id) => [e.company,id].join('/');
const fingerprint = e => JSON.stringify(Object.entries(e).sort(([a],[b])=>a<b?-1:a>b?1:0),
  (_,v)=>typeof v==='bigint'?v.toString():v);

// Replay a single open interval. A bill substitutes net value for its covered
// portion of a receipt at the receipt date. Its journal stays at the bill date.
function replay(input,closedThrough=0,averageReturn=false) {
  const unique = new Map(), voided = new Set();
  for (const e of input) {
    if (e.day <= closedThrough) throw Error('closed');
    const old = unique.get(key(e));
    if (old && fingerprint(old)!==fingerprint(e)) throw Error('conflicting retry');
    unique.set(key(e),e);
  }
  const events = [...unique.values()].sort((a,b)=>a.day-b.day || a.id-b.id || a.company-b.company);
  const seen = new Map(), adjustments = new Map();
  function original(e,kind) {
    const src = seen.get(key(e,e.ref));
    if (!src || src.kind!==kind || scope(src)!==scope(e) || voided.has(key(src))) throw Error('origin');
    return src;
  }
  for (const e of events) {
    if (e.kind==='void') {
      const src = seen.get(key(e,e.ref));
      if (!src || !['receipt','issue','transfer'].includes(src.kind) ||
          scope(src)!==scope(e) || voided.has(key(src))) throw Error('void');
      voided.add(key(src));
    }
    seen.set(key(e),e);
  }
  seen.clear();
  for (const e of events) {
    if (e.kind==='void' || voided.has(key(e))) continue;
    if (e.q<=0n || e.v<0n) throw Error('invalid input');
    if (e.kind==='bill') {
      const src = original(e,'receipt');
      const a = adjustments.get(key(src)) || {qty:0n,net:0n};
      a.qty+=e.q; a.net+=e.v;
      if (a.qty>src.q) throw Error('overbilled');
      adjustments.set(key(src),a);
    }
    seen.set(key(e),e);
  }
  seen.clear();
  const balances = new Map(), links = new Map(), log = [];
  let variance=0n, used=0n, stock=0n, vat=0n, payable=0n, creditNet=0n, creditTax=0n;
  function update(e,q,v,leg=e.kind) {
    const k = scope(e), b = balances.get(k) || {q:0n,v:0n};
    b.q+=q; b.v+=v;
    if (b.q<0n) throw Error('shortage');
    if (b.v<0n || (!b.q && b.v)) throw Error('valuation exception');
    balances.set(k,b);
    log.push([e.day,e.id,k,leg,e.ref??'',q,v,b.q,b.v,b.q?div(b.v*S,b.q):'',
      used,stock,vat,payable,creditNet,creditTax,variance]);
  }
  for (const e of events) {
    if (e.kind==='void' || voided.has(key(e))) continue;
    if (e.kind==='receipt' || e.kind==='opening') {
      const a = adjustments.get(key(e));
      update(e,e.q,a ? a.net+div(e.v*(e.q-a.qty),e.q) : e.v);
    } else if (e.kind==='issue' || e.kind==='transfer') {
      const b=balances.get(scope(e));
      if (!b || e.q>b.q) throw Error('shortage');
      const cost=div(b.v*e.q,b.q);
      if (e.kind==='issue') {
        used+=cost;
        links.set(key(e),{qty:e.q,net:cost});
        update(e,-e.q,-cost);
      } else {
        if (e.to===e.branch || !e.to) throw Error('destination');
        update(e,-e.q,-cost,'transfer-out');
        update({...e,branch:e.to},e.q,cost,'transfer-in');
      }
    } else if (e.kind==='job-return') {
      const src=original(e,'issue'), left=links.get(key(src));
      if (src.job!==e.job) throw Error('job');
      if (e.q>left.qty) throw Error('over-return');
      const cost=div(left.net*e.q,left.qty);
      left.qty-=e.q; left.net-=cost; used-=cost;
      update(e,e.q,cost);
    } else if (e.kind==='bill') {
      stock+=e.v; vat+=e.tax; payable+=e.v+e.tax;
      links.set(key(e),{qty:e.q,net:e.v,tax:e.tax});
      update(e,0n,0n);
    } else if (e.kind==='supplier-return') {
      const src=original(e,'bill'), left=links.get(key(src));
      if (e.q>left.qty) throw Error('over-return');
      const cost=e.q===left.qty ? left.net : div(src.v*e.q,src.q*CENT)*CENT;
      const tax=e.q===left.qty ? left.tax : div(src.tax*e.q,src.q*CENT)*CENT;
      if (cost>left.net || tax>left.tax) throw Error('rounding exception');
      left.qty-=e.q; left.net-=cost; left.tax-=tax;
      links.set(key(e),{qty:e.q,net:cost,tax});
      const b=balances.get(scope(e));
      if (!b || b.q<e.q) throw Error('shortage');
      const value=averageReturn ? div(b.v*e.q,b.q) : cost;
      variance+=value-cost;
      update(e,-e.q,-value);
    } else if (e.kind==='credit') {
      const src=original(e,'supplier-return'), left=links.get(key(src));
      if (e.q>left.qty) throw Error('over-credit');
      const net=e.q===left.qty ? left.net : div(left.net*e.q,left.qty*CENT)*CENT;
      const tax=e.q===left.qty ? left.tax : div(left.tax*e.q,left.qty*CENT)*CENT;
      left.qty-=e.q; left.net-=net; left.tax-=tax;
      stock-=net; vat-=tax; payable-=net+tax; creditNet+=net; creditTax+=tax;
      update(e,0n,0n);
    } else throw Error('kind');
    seen.set(key(e),e);
    assert.equal(stock+vat,payable);
  }
  return {balances,variance,used,stock,vat,payable,creditNet,creditTax,log};
}

const results=[], movements=[];
const show = arr => arr.map(fmt).join(' / ');
const balance = (r,k='1007/10/61') => {
  const b=r.balances.get(k);
  return [b.q,b.v,b.q ? div(b.v*S,b.q) : 'none'];
};
const financial = r => [r.stock,r.vat,r.payable];
const both = r => [...balance(r),...balance(r,'1007/11/61')];
function check(name,basis,expected,fn) {
  const actual=show(fn());
  assert.equal(actual,expected,name);
  results.push([name,basis,expected,actual,'PASS']);
}
function test(name,events,expected,read=balance,basis='proposal') {
  check(name,basis,expected,()=>{
    const r=replay(events);
    for (const entry of r.log) movements.push([name,...entry]);
    return read(r);
  });
}
function rejects(name,events,error,closed=0) {
  check(name,'proposal guard',error,()=>{
    assert.throws(()=>replay(events,closed),e=>e.message===error);
    return [error];
  });
}
const opening=(q,v,opts)=>row(1,'opening',q,v,opts);
const seq=[receive(1,10,1000),receive(2,10,1500),issue(3,5),receive(4,5,825)];
test('SC06-moving',seq,'100 / 125 / 125 / 135 / 20 / 2700 / 625',
  r=>[...r.log.map(x=>x[9]),...balance(r).slice(0,2),r.used]);
test('SC06-opening',[opening(10,1000),seq[1]],'20 / 2500 / 125');
const branches=[opening(10,1250),receive(2,2,200,{branch:11}),transfer(3,3)];
test('SC09-transfer',branches,'7 / 875 / 125 / 5 / 575 / 115 / 1450',
  r=>[...both(r),sum([...r.balances.values()].map(b=>b.v))]);
test('SC09-company-item',[...branches,receive(1,9,90,{company:1008}),receive(4,3,30,{item:62})],
  '7 / 875 / 125 / 5 / 575 / 115 / 9 / 90 / 10 / 3 / 30 / 10',
  r=>[...both(r),...balance(r,'1008/10/61'),...balance(r,'1007/10/62')]);
const discount=allocate(dec(5),[dec(25),dec(45)]);
const nets=[dec(25)-discount[0],dec(45)-discount[1]];
check('SC07-discount','Z4-13 fixture','23.21 / 41.79',()=>nets);
const purchase=[receive(1,2,25),receive(2,3,45),bill(3,2,fmt(nets[0]),1,'3.75'),bill(4,3,fmt(nets[1]),2,'6.75')];
const reconcile=r=>[...balance(r),...financial(r)];
test('SC07-taxable',purchase,'5 / 65 / 13 / 65 / 10.5 / 75.5',reconcile,'Z4-13 fixture');
test('SC07-exempt',purchase.map(e=>({...e,tax:0n})),'5 / 65 / 13 / 65 / 0 / 65',reconcile,'Z4-13 fixture');
const split=[row(7,'supplier-return',2,0,{ref:3}),row(8,'credit',1,0,{ref:7}),row(9,'credit',1,0,{ref:7})];
test('SC08-before-credit',[...purchase,split[0]],'3 / 41.79 / 13.93 / 65 / 10.5 / 75.5',reconcile);
test('SC08-two-credits',[...purchase,...split],'11.61 / 1.88 / 11.6 / 1.87 / 3 / 41.79 / 13.93 / 41.79 / 6.75 / 48.54',
  r=>{const first=r.log.at(-2);return [first[14],first[15],r.creditNet-first[14],r.creditTax-first[15],...reconcile(r)];},
  'Z4-13 fixture');
const higher=[...purchase,receive(5,5,100),bill(6,5,100,5,15)];
test('SC08-higher',higher,'10 / 165 / 16.5');
test('SC08-original-net',[...higher,...split],'8 / 141.79 / 17.72375 / 141.79 / 21.75 / 163.54 / 9.79',
  r=>[...reconcile(r),balance(replay(higher))[2]*2n-r.creditNet]);
rejects('SC08-extra-credit',[...purchase,...split,row(10,'credit',1,0,{ref:7})],'over-credit');
rejects('SC08-extra-return',[...purchase,...split,row(10,'supplier-return',1,0,{ref:3})],'over-return');
const workshop=[opening(10,'333.33'),issue(2,3),receive(3,3,165),returned(4,1,2)];
test('SC08-fractional',workshop,'99.999 / 33.333 / 11 / 431.664 / 39.242182',
  r=>[-r.log[1][6],r.log[3][6],...balance(r)]);
test('SC11-job',[receive(1,2,250),issue(2,2),returned(3,1,2)],'1 / 125 / 125 / 125 / 150',r=>[...balance(r),r.used,dec(150)]);
rejects('SC08-job-over',[...workshop,returned(5,3,2)],'over-return');
rejects('SC08-unknown',[...workshop,returned(5,1,99)],'origin');
rejects('SC08-job-mismatch',[...workshop,{...returned(5,1,2),job:22}],'job');
rejects('SC08-other-company',[...workshop,{...returned(5,1,2),company:1008}],'origin');
rejects('SC08-other-branch',[...workshop,{...returned(5,1,2),branch:11}],'origin');

// These are invented inputs, not fields or posting rules observed in Sigma.
const freight=allocate(dec('10.01'),nets);
check('SC07-freight','proposal','3.57 / 6.44 / 10.01',()=>[...freight,sum(freight)]);
check('SC07-one-cent','proposal','0.01 / 0 / 0',()=>allocate(dec('0.01'),[1n,1n,1n]));
check('SC07-no-basis','proposal guard','basis',()=>{
  assert.throws(()=>allocate(dec(1),[0n,0n]),/^Error: basis$/);return ['basis'];
});
function landed(nonrecoverable) {
  const tax=[dec('3.75'),dec('6.75')];
  return nets.map((n,i)=>receive(i+1,i+2,fmt(n+freight[i]+(nonrecoverable?tax[i]:0n))));
}
test('SC07-recoverable',landed(false),'5 / 75.01 / 15.002');
test('SC07-nonrecoverable',landed(true),'5 / 85.51 / 17.102');
function pack(count,factor,total,rate) {
  if (factor<=0n || rate<=0n) throw Error('conversion');
  return receive(1,fmt(div(count*factor,S)),fmt(div(total*rate,S)));
}
test('SC07-pack-fx',[pack(dec(1),dec(10),dec(50),dec('3.75')),issue(2,3)],
  '7 / 131.25 / 18.75 / 56.25',r=>[...balance(r),r.used]);
check('SC07-no-conversion','proposal guard','conversion',()=>{
  assert.throws(()=>pack(S,0n,S,S),/^Error: conversion$/);return ['conversion'];
});
const before=[receive(1,10,1000),issue(2,2),transfer(3,3),issue(4,1,{branch:11})];
const after=[...before,bill(5,10,1100,1)];
test('SC06-provisional',before,'5 / 500 / 100 / 2 / 200 / 100 / 300 / 0',r=>[...both(r),r.used,r.stock]);
test('SC06-late-bill',after,'5 / 550 / 110 / 2 / 220 / 110 / 330 / 1100 / 0',
  r=>[...both(r),r.used,r.stock,r.stock-r.used-sum([...r.balances.values()].map(b=>b.v))]);
test('SC06-partial',[receive(1,10,1000),bill(2,4,440,1)],'10 / 1040 / 104 / 440 / 600',
  r=>[...balance(r),r.stock,balance(r)[1]-r.stock]);
rejects('SC06-overbill',[...after,bill(6,1,110,1)],'overbilled');
test('SC10-zero',[receive(1,3,1),issue(2,1),issue(3,2),receive(4,2,18)],
  '0.333333 / 0.666667 / 0 / 0 / 2 / 18 / 9',r=>[-r.log[1][6],-r.log[2][6],r.log[2][7],r.log[2][8],...balance(r)]);
test('SC10-backdate',[receive(1,2,20),issue(2,1,{day:3}),receive(3,2,40,{day:2})],
  '3 / 45 / 15 / 15',r=>[...balance(r),r.used]);
test('SC10-same-time',[issue(2,1,{day:1}),receive(1,2,20),receive(3,2,40,{day:1})],
  '3 / 50 / 16.666667 / 10',r=>[...balance(r),r.used]);
test('SC10-replay',[...after,...after].reverse(),'5 / 550 / 110 / 2 / 220 / 110 / 6',r=>{
  assert.deepEqual(r,replay(after));return [...both(r),r.log.length];
});
rejects('SC10-conflict',[...after,bill(5,10,1200,1)],'conflicting retry');
rejects('SC10-shortage',[...branches,issue(4,8)],'shortage');
rejects('SC10-closed',[receive(1,1,50)],'closed',1);
test('SC10-void-transfer',[...branches,row(4,'void',0,0,{ref:3})],'10 / 1250 / 125 / 2 / 200 / 100',both);
rejects('SC10-void-dependent',[...before,row(5,'void',0,0,{ref:3})],'shortage');
rejects('SC10-void-billed',[...after,row(6,'void',0,0,{ref:1})],'origin');
rejects('SC08-residual',[receive(1,1,100),bill(2,1,100,1),receive(3,1,200),issue(4,1),
  row(5,'supplier-return',1,0,{ref:2})],'valuation exception');
// Compare average valuation of the physical return with the same supplier credit.
// A positive variance means stock removed exceeds the net credit. No GL is written.
function alternative(name,events,expected) {
  check(name,'alternative only',expected,()=>{
    const r=replay(events,0,true);
    for (const entry of r.log) movements.push([name,...entry]);
    const v=sum([...r.balances.values()].map(b=>b.v));
    assert.equal(v+r.used+r.variance,r.stock);
    return [...balance(r),r.used,r.stock,r.variance];
  });
}
alternative('SC08-average-higher',[...higher,...split],'8 / 132 / 16.5 / 0 / 141.79 / 9.79');
alternative('SC08-average-last',[receive(1,1,100),bill(2,1,100,1),receive(3,1,200),bill(4,1,200,3),
  issue(5,1),row(6,'supplier-return',1,0,{ref:2}),row(7,'credit',1,0,{ref:6})],
  '0 / 0 / none / 150 / 200 / 50');
alternative('SC08-average-negative',[receive(1,1,200),bill(2,1,200,1),receive(3,1,100),bill(4,1,100,3),
  issue(5,1),row(6,'supplier-return',1,0,{ref:2}),row(7,'credit',1,0,{ref:6})],
  '0 / 0 / none / 150 / 100 / -50');
test('SC06-negative-delta',[...before,bill(5,10,900,1)],'5 / 450 / 90 / 2 / 180 / 90 / 270 / 900',
  r=>[...both(r),r.used,r.stock]);
test('SC06-two-bills',[receive(1,10,1000),bill(2,4,440,1),bill(3,6,570,1)],'10 / 1010 / 101 / 1010',
  r=>[...balance(r),r.stock]);
test('SC10-void-issue',[receive(1,10,1000),issue(2,5),receive(3,5,1000),row(4,'void',0,0,{ref:2})],
  '15 / 2000 / 133.333333 / 0',r=>[...balance(r),r.used]);
rejects('SC10-double-void',[...branches,row(4,'void',0,0,{ref:3}),row(5,'void',0,0,{ref:3})],'void');
test('SC07-fractional-qty',[receive(1,'1.25','12.53'),issue(2,'0.375'),returned(3,'0.125',2)],
  '1 / 10.024 / 10.024 / 2.506',r=>[...balance(r),r.used]);
check('SC07-conservation','deterministic sweep','1000',()=>{
  for (let i=1n;i<=1000n;i++) {
    const amount=i*CENT;
    const pieces=allocate(amount,[i%17n,13n,i%53n,123n]);
    assert.equal(sum(pieces),amount);
    assert(pieces.every(x=>x>=0n && x%CENT===0n));
    const r=replay([receive(1,10,fmt(amount)),issue(2,3),transfer(3,4),returned(4,1,2),
      bill(5,10,fmt(amount+CENT),1)]);
    assert.equal(sum([...r.balances.values()].map(b=>b.v))+r.used,amount+CENT);
    assert.equal(sum([...r.balances.values()].map(b=>b.q)),8n*S);
  }
  return [1000];
});
rejects('SC08-negative-value',[receive(1,1,200),bill(2,1,200,1),receive(3,1,100),bill(4,1,100,3),
  issue(5,1),row(6,'supplier-return',1,0,{ref:2})],'valuation exception');
test('SC09-late-mixed',[receive(1,10,1000),receive(2,2,200,{branch:11}),transfer(3,3),
  issue(4,1,{branch:11}),bill(5,10,1100,1)],'7 / 770 / 110 / 4 / 424 / 106 / 106 / 1300',
  r=>[...both(r),r.used,sum([...r.balances.values()].map(b=>b.v))+r.used]);
test('SC08-split-job',[receive(1,3,1),issue(2,3),returned(3,1,2),returned(4,1,2),returned(5,1,2)],
  '3 / 1 / 0.333333 / 0',r=>[...balance(r),r.used]);
const csv=rows=>rows.map(r=>r.map(v=>'"'+fmt(v).replaceAll('"','""')+'"').join(',')).join('\n')+'\n';
const output={
  'results.csv':csv([['scenario','basis','expected','actual','result'],...results]),
  'movements.csv':csv([['scenario','day','event','company/branch/item','leg','origin','deltaQty','deltaValue',
    'quantity','value','average','netUsage','billStockNet','inputTaxNet','payableNet','creditsNet','creditsTax','returnVariance'],...movements])
};
for (const [name,data] of Object.entries(output)) {
  const file=path.join(__dirname,name);
  if (process.argv.includes('--write')) fs.writeFileSync(file,data);
  else assert.equal(fs.readFileSync(file,'utf8').replaceAll('\r\n','\n'),data,name);
}
console.log(results.length+' scenarios passed, '+movements.length+' replay rows. '+(process.argv.includes('--write')?'Written.':'Verified.'));
