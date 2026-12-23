import {readFileSync} from 'node:fs'
import assert from 'node:assert/strict'

const examples = JSON.parse(readFileSync(new URL('./examples.json', import.meta.url), 'utf8'))
assert.equal(examples.length, 5)
assert.equal(new Set(examples.map(e => e.id)).size, examples.length)
for (const e of examples) {
  for (const lines of [e.at980, e.at1040]) {
    assert.equal(lines.join(' '), e.input, e.id)
  }
  assert.equal(e.final980.length, 2, e.id)
  const changedCopy = e.final980.join(' ') !== e.input
  const movedBreak = e.final980.join('\n') !== e.at980.join('\n')
  assert.equal(e.review980, changedCopy ? 'shorten' : movedBreak ? 'rebreak' : 'keep', e.id)
}
const cents = 6 * examples.length
const counts = {
  keptAfterReview: examples.length, // Assumed, including all edited drafts.
  fits980: examples.filter(e => e.at980.length <= 2).length,
  untouched980: examples.filter(e => e.review980 === 'keep').length,
  fits1040: examples.filter(e => e.at1040.length <= 2).length,
}
assert.deepEqual(Object.values(counts), [5, 2, 1, 3])
for (const [gate, count] of Object.entries(counts)) {
  console.log(gate, count, 'of', examples.length, '$' + (cents / 100 / count).toFixed(2))
}
