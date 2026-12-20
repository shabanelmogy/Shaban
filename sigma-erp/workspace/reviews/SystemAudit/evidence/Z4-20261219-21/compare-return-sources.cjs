// Offline, bounded audit examples only. Integer quantities, integer minor units.
// Enumerate every way of assigning whole units to eligible issue lines. Never
// treat the report's inferred header as a stored source or select a preferred split.
'use strict';
const assert = require('node:assert/strict');
const base = { company: 1007, branch: 10, job: 55, item: 61 };
const issue = (id, qty, cents, day, extra = {}) =>
  ({ ...base, id, qty, cents, day, at: day, active: true, ...extra });
const ret = (qty, day, extra = {}) => ({ ...base, qty, day, at: day, ...extra });
const keys = Object.keys(base);
function options(sources, returns) {
  assert.equal(new Set(sources.map(s => s.id)).size, sources.length);
  assert.ok(sources.length <= 6 && returns.length <= 4);
  const remaining = sources.map(s => s.qty);
  const answers = [];
  function assign(r, i, needed, value, totals) {
    if (needed === 0) {
      const next = [...totals, value];
      if (r + 1 === returns.length) answers.push(next);
      else assign(r + 1, 0, returns[r + 1].qty, 0, next);
      return;
    }
    if (i === sources.length) return;
    const row = returns[r], s = sources[i];
    const eligible = s.active && s.day <= row.day && s.at <= row.at &&
      keys.every(k => s[k] === row[k]) && (row.source == null || s.id === row.source);
    const limit = eligible ? Math.min(needed, remaining[i]) : 0;
    for (let used = 0; used <= limit; ++used) {
      remaining[i] -= used;
      assign(r, i + 1, needed - used, value + used * s.cents, totals);
      remaining[i] += used;
    }
  }
  assign(0, 0, returns[0].qty, 0, []);
  return answers;
}
const lines = ['Scenario,FeasibleSplits,FirstReturnMin,FirstReturnMax,AllReturnsMin,AllReturnsMax'];
function check(name, sources, returns, splits, expectedFirst, expectedTotal = expectedFirst) {
  const values = options(sources, returns);
  assert.equal(values.length, splits, name);
  const unique = arr => [...new Set(arr)].sort((a,b) => a-b);
  const first = unique(values.map(a => a[0]));
  const total = unique(values.map(a => a.reduce((x,y) => x+y,0)));
  assert.deepEqual(first, expectedFirst, name);
  assert.deepEqual(total, expectedTotal, name);
  const range = arr => arr.length ? [arr[0], arr.at(-1)].map(c => (c/100).toFixed(2)) : ['', ''];
  lines.push([name, splits, ...range(first), ...range(total)].join(','));
}
// No intervening balance in the SQL example: one at 100 then two at 160.
// Their issue costs are illustrative inputs. SQL does not persist these costs.
const a = issue(101, 1, 10000, 1), b = issue(102, 2, 16000, 2);
check('two-units', [a,b], [ret(2,3)], 2, [26000,32000]);
check('one-unit', [a,b], [ret(1,3)], 2, [10000,16000]);
check('all-units', [a,b], [ret(3,3)], 1, [42000]);
check('split-over-two-returns', [a,b], [ret(2,3),ret(1,4)], 2, [26000,32000], [42000]);
check('reserved-by-second-return', [a,b], [ret(2,3),ret(1,4,{source:101})], 1, [32000], [42000]);
check('known-second-issue', [a,b], [ret(2,3,{source:102})], 1, [32000]);
check('inferred-header-insufficient', [a,b], [ret(2,3,{source:101})], 0, []);
check('over-return', [a,b], [ret(2,3),ret(2,4)], 0, []);
check('quantity-before-replenishment', [a,b], [ret(2,1)], 0, []);
check('future-day-approved-early', [a,{...b,at:1}], [ret(1,1)], 1, [10000]);
check('late-approval', [a,{...b,at:5}], [ret(1,3)], 1, [10000]);
check('same-cost-different-lines', [a,{...b,cents:10000}], [ret(1,3)], 2, [10000]);
check('void-source', [a,{...b,active:false}], [ret(2,3)], 0, []);
for (const key of keys)
  check('different-' + key, [a,{...b,[key]:9999}], [ret(2,3)], 0, []);
check('same-header-two-lines', [{...a,header:80},{...b,header:80}], [ret(2,3)], 2, [26000,32000]);
check('fractional-prices', [{...a,cents:10001},{...b,cents:16002}], [ret(2,3)], 2, [26003,32004]);
console.log(lines.join('\n'));
