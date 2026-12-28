// No packages or network access. Default mode checks both files without modifying them.
// Optional maintainer mode: node check-matrix.mjs --model PATH/TO/model.js [--write]
import { readFileSync, writeFileSync } from 'node:fs'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'
import assert from 'node:assert/strict'

const jsonFile = new URL('fit-matrix.json', import.meta.url)
const csvFile = new URL('fit-matrix.csv', import.meta.url)
const args = process.argv.slice(2)
const regenerate = args[0] === '--model' && args.length === 3 && args[2] === '--write'
if (args.length && !regenerate && !(args[0] === '--model' && args.length === 2)) {
  throw new Error('Usage: node check-matrix.mjs [--model PATH/TO/model.js [--write]]')
}
const assumptions = {
  units: 'mm',
  wall_each_face_mm: 3,
  between_neighbors_mm: 2,
  extra_vertical_reserve_mm: 0,
  use_shelf_limit: false,
  identical_reels_per_bin: true,
  layouts: {
    edge_length: 'One layer. Rim widths follow inside length.',
    edge_width: 'One layer. Rim widths follow inside width.',
    flat: 'Flanges horizontal. Rim widths follow inside height.'
  },
  tie_order: ['edge_length', 'edge_width', 'flat'],
  negative_four_row_margins: 'Shortfall for four reels on edge along length, ignoring other layouts.',
  precision: 'Exact decimal inputs. Equality passes. No manufacturing tolerance added.',
  status: 'Dimension-based estimates. No physical test or load rating.'
}
const layoutNames = assumptions.tie_order
const csv = rows => {
  const fields = Object.keys(rows[0])
  const cell = v => typeof v === 'number' ? String(v) : '"' + v.replaceAll('"', '""') + '"'
  return [fields.join(','), ...rows.map(row => fields.map(k => cell(row[k])).join(','))].join('\n') + '\n'
}

function fromModel(model) {
  const rows = []
  for (const bin of model.bins) for (const reel of model.reels) {
    const s = model.preset({b: bin.id, r: reel.id, wall: 3, gap: 2, lid: 0, qty: 4, mode: 'auto', shelf: false})
    assert.ok(model.valid(s))
    const {options, total, i} = model.fit(s)
    rows.push({
      bin_id: bin.id, bin_name: bin.name,
      inside_length_mm: s.l, inside_width_mm: s.y, inside_height_mm: s.h,
      reel_id: reel.id, reel_name: reel.name, diameter_mm: s.d, rim_width_mm: s.w,
      edge_length: options[0].total, edge_width: options[1].total, flat: options[2].total,
      capacity: total, best_layout: total ? layoutNames[i] : 'none',
      four_row_length_left_mm: model.n(s.l-model.need(4,s.w,2,3),6),
      four_row_width_left_mm: model.n(s.y-model.need(1,s.d,2,3),6),
      four_row_height_left_mm: model.n(s.h-model.need(1,s.d,2,3),6),
      bin_source: bin.src, reel_source: reel.src
    })
  }
  return {schema_version: 1, source_snapshot: '2026-12-28', assumptions, rows}
}

// Independently count by trying whole reels one at a time in integer micrometres.
function check(matrix) {
  assert.equal(matrix.schema_version, 1)
  assert.deepEqual(matrix.assumptions, assumptions)
  const u = mm => Math.round(mm * 1000)
  const slots = (span, size) => {
    let count = 0
    while ((count + 1) * size + count * 2000 + 6000 <= span) count++
    return count
  }
  const bins = new Map(), reels = new Map(), pairs = new Map()
  const unique = (map, key, reference) => {
    if (map.has(key)) assert.deepEqual(map.get(key), reference)
    else map.set(key, reference)
  }
  for (const r of matrix.rows) {
    const key = r.bin_id + '/' + r.reel_id
    assert.ok(!pairs.has(key),key)
    pairs.set(key, r)
    const [L,W,H,D,R] = [r.inside_length_mm,r.inside_width_mm,r.inside_height_mm,r.diameter_mm,r.rim_width_mm].map(x => {
      assert.ok(Number.isFinite(x) && x >= 1 && x <= 5000)
      return u(x)
    })
    for (const url of [r.bin_source, r.reel_source]) assert.equal(new URL(url).protocol, 'https:')
    unique(bins, r.bin_id, [L,W,H,r.bin_name,r.bin_source])
    unique(reels, r.reel_id, [D,R,r.reel_name,r.reel_source])
    const upright = Number(D + 6000 <= H)
    const capacities = [
      slots(L,R) * slots(W,D) * upright,
      slots(L,D) * slots(W,R) * upright,
      slots(L,D) * slots(W,D) * slots(H,R)
    ]
    assert.deepEqual(layoutNames.map(k => r[k]), capacities, key)
    assert.equal(r.capacity, Math.max(...capacities), key)
    assert.equal(r.best_layout, r.capacity ? layoutNames[capacities.indexOf(r.capacity)] : 'none', key)
    assert.deepEqual([r.four_row_length_left_mm,r.four_row_width_left_mm,r.four_row_height_left_mm],
      [(L - 4*R - 12000)/1000, (W - D - 6000)/1000, (H - D - 6000)/1000], key)
  }
  assert.deepEqual([bins.size,reels.size,pairs.size], [25,20,500])
  assert.equal(pairs.get('3932/b1').capacity, 3)
  assert.equal(pairs.get('3932/b1').four_row_length_left_mm, -0.6)
  assert.equal(pairs.get('3932/r1').four_row_length_left_mm, 7.4)
  assert.equal(pairs.get('3933/b1').capacity, 4)
}

const fromSource = args.length ? fromModel(await import(pathToFileURL(resolve(args[1])).href)) : null
if (fromSource) check(fromSource)
if (regenerate) {
  writeFileSync(jsonFile, JSON.stringify(fromSource, null, 2) + '\n')
  writeFileSync(csvFile, csv(fromSource.rows))
}
const saved = JSON.parse(readFileSync(jsonFile,'utf8'))
check(saved)
if (fromSource) assert.deepEqual(saved,fromSource)
assert.ok(readFileSync(csvFile,'utf8').replaceAll('\r\n','\n') === csv(saved.rows), 'CSV and JSON differ')
console.log('Verified 500 unique combinations, 1,500 layout counts and all four-reel margins.' + (fromSource ? ' Matches source model.' : ''))
