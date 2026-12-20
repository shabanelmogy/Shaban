// node check.cjs <absolute path to the Angular workspace's node_modules/xlsx>
const fs = require('node:fs'), path = require('node:path'), assert = require('node:assert/strict');
const X = require(process.argv[2] || 'xlsx');
const file = n => path.join(__dirname,n);
const json = n => JSON.parse(fs.readFileSync(file(n+'.json'),'utf8'));
function read(name,header) {
  const book=X.readFile(file(name),{raw:true,codepage:65001});
  return X.utils.sheet_to_json(book.Sheets[book.SheetNames[0]],{header,defval:''});
}
const csv=n=>read(n+'.csv'), pairs={};
const log = ['Z4-20261220-48 | hosted trial 1007 | saved evidence only'];
const views=json('verified');
assert.equal(views.length,16);
assert.equal(new Set(views.map(v=>v.route+'-'+v.width)).size,16);
for(const v of views) {
  assert.equal(v.errors.length+v.failures.length,0);
  assert.equal(v.overflow,0);
  assert.ok(v.calls.some(c=>c[1]===200));
}
for(const route of [...new Set(views.map(v=>'en-'+v.route)),'fy2026']){
  const a=read(route+'-1366.xlsx',1), b=read(route+'-390.xlsx',1);
  assert.deepEqual(a,b);
  pairs[route]=a;
  log.push(route+' identical cells at 1366x768 and 390x844 | '+a.length+' rows incl. headings and totals');
}
const cards=csv('items'), units=csv('units'), moves=csv('history'), links=csv('sources');
assert.equal(cards.length,29);
assert.equal(csv('catalog')[0].activeUnits,'29');
assert.equal(csv('catalog')[0].activeBranches,'29');
assert.equal(units.length,17);
assert.equal(units.filter(x=>['1','2','4'].includes(x.itemId)&&x.unit==='22').length,16);
assert.ok(units.every(x=>x.unitActive==='True'&&x.unit===x.baseUnit));
assert.equal(csv('archive').reduce((sum,x)=>sum+Number(x.archived),0),30);
assert.equal(links.length,1);
assert.deepEqual([links[0].returnId,links[0].issueId,links[0].linked,links[0].Quantity],['5','11','1','1']);
assert.equal(moves.length,11);
const balances=new Map();
for(const m of moves){
  assert.ok(m.effectiveAt && m.branch && m.item==='4');
  const key=m.item+'-'+m.branch, qty=(balances.get(key)||0)+Number(m.qty);
  assert.equal(qty,Number(m.branchBalance));
  assert.ok(qty>=0 && Number(m.companyBalance)>=0);
  balances.set(key,qty);
}
assert.equal(balances.get('4-2'),9);
assert.equal(balances.get('4-3'),0);
const summary=pairs['en-StockSummary'].slice(1,30), detail=pairs['en-DetailedStockReport'].slice(1,30);
for(const c of cards) {
  const a=summary.filter(x=>x[1]===c.itemName), b=detail.filter(x=>x[1]===c.itemName);
  assert.equal(a.length,1,c.itemName);
  assert.equal(b.length,1,c.itemName);
  const s=a[0], d=b[0];
  assert.deepEqual([s[0],s[5],s[8],s[9],s[10],s[11]],[d[0],d[11],d[7],d[8],d[9],d[14]]);
  assert.equal(s[5],Number(c.MaximumQuantity));
  assert.equal(s[8],moves.filter(m=>m.item===c.Id).reduce((sum,m)=>sum+Number(m.qty),0));
  assert.equal(d[3]+d[4]-d[5],d[7]);
  assert.ok(s[8]>=0 && s[8]<=s[5]);
  if(c.Id==='4') assert.deepEqual(d.slice(3,10),[10,2,3,-1,9,'0.00','0.00']);
}
assert.deepEqual(pairs['en-ItemIssueReport'].slice(1,3).map(x=>x.slice(7,11)),[[11,1,'125.00','125.00'],[12,1,'125.00','125.00']]);
assert.deepEqual(pairs['en-ItemsReturnReport'][1].slice(6,10),[11,1,'125.00','125.00']);
log.push('29/29 stock rows match SQL by unique item name and both exports by code. 28 zero, 1 positive, 0 negative.',
 '11 signed branch events including reversals. No negative running balance. Item 4 ends at 9 in branch 2, 0 in branch 3. Maximum 12.',
 'Item 28 ends at zero. 30 archived rows. 17/17 unit references match. Return 5 linked to issue 11.',
 'Job price 125 is not inventory cost. Item 4 has zero unit cost and stock value. D26 and Z4-VAL01 remain open.');
const led=json('ledger'), asset=json('asset'), j=csv('journals');
assert.equal(led.length,18);
assert.ok(led.every(x=>x.status===200));
for(const [branch,total] of [[0,140061.71],[2,133110.67],[3,100]]){
  const scope=led.filter(x=>x.branch===branch), trial=scope.find(x=>x.a===0);
  assert.equal(trial.totals.totalDebit,total);
  assert.equal(trial.totals.totalCredit,total);
  for(const [a,id,side,amt] of [[29,260,'debit',36000],[13,260,'credit',36000],[53,259,'debit',1000],[31,259,'credit',1000]]){
    const gl=scope.find(x=>x.a===a);
    assert.equal(gl.lines.filter(x=>x.journalVoucherId===id&&Number(x[side])===amt).length,branch===3?0:1);
    assert.equal(j.filter(x=>+x.Id===id&&+x.AccountId===a&&x.IsPosted==='True'&&x.ApprovalStatus==='0'&&+x[side==='debit'?'Debit':'Credit']===amt).length,1);
  }
  assert.equal(+scope.find(x=>x.a===111).totals.endingBalance,0);
}
assert.equal(asset.repeatSaveAvailable,false);
assert.deepEqual(asset.rows,[[37,1,1000,35000]]);
assert.deepEqual(pairs.fy2026[1].slice(-3),['0.00','1,000.00','35,000.00']);
assert.deepEqual(pairs['en-depreciationReportFy'][1].slice(-3),['1,000.00','0.00','35,000.00']);
assert.equal(pairs['en-asset'][1][4],'36,000.00');
assert.equal(pairs['en-depreciationDetail'][2][7],'1,000.00');
assert.equal(pairs['en-depreciationSummary'][1][9],'35,000.00');
assert.deepEqual(json('fy-print').filter(x=>x.enabled&&x.printCalled&&x.overflow===0).map(x=>x.width),[1366,390]);
log.push('Asset 37, cost JV 260 = 36000, depreciation JV 259 = 1000, net 35000. Repeat save unavailable.',
 '18 successful ledger/trial balance responses. Equal sides: branch 2 = 133110.67, branch 3 = 100, all = 140061.71.',
 'FY2026 explicit selection, default FY2027 carries depreciation forward. Print invocation intercepted on both viewports. No physical device or printer sign-off.');
console.log(log.join('\n'));