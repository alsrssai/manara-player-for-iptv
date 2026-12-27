// Checks rights.json, which every installed copy of the app reads daily.
const fs = require('fs'), file = process.argv[2] || 'rights.json', errs = [];
const raw = fs.readFileSync(file);
if (raw.length > 300 * 1024) errs.push('file is larger than 300 KB');
const j = JSON.parse(raw.toString('utf8'));
const rx = (s, w) => {
  if (typeof s !== 'string' || !s) return errs.push(`${w}: empty pattern`);
  if (s.length >= 700) errs.push(`${w}: pattern is 700 characters or more`);
  try { new RegExp(s, 'i'); } catch (e) { errs.push(`${w}: ${e.message}`); }
};
if (j.v !== 1) errs.push('v must be 1');
if (!/^\d{4}-\d{2}-\d{2}$/.test(j.updated || '') || isNaN(Date.parse(j.updated))) errs.push('updated is not a date');
for (const [k, s] of Object.entries(j.brands || {})) rx(s, `brand ${k}`);
if (!Array.isArray(j.rules) || !j.rules.length) errs.push('no rules');
(j.rules || []).forEach((r, i) => {
  rx(r.c, `rule ${i} c`); if (r.x) rx(r.x, `rule ${i} x`);
  if (!Array.isArray(r.h)) return errs.push(`rule ${i}: h is not a list`);
  for (const h of r.h) for (const b of [].concat(h[1]).flatMap(x => String(x).split(/[\s,|]+/)).filter(Boolean))
    if (!Object.hasOwn(j.brands || {}, b)) errs.push(`rule ${i} (${h[0]}): unknown brand ${b}`);
});
errs.forEach(e => console.log('FAIL ' + e));
if (errs.length) process.exit(1);
console.log(`OK   rights.json: ${Object.keys(j.brands).length} brands, ${j.rules.length} rules, updated ${j.updated}`);
