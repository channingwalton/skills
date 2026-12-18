import assert from 'node:assert/strict'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'

const { expiringTokenIds } = await import(pathToFileURL(resolve('expiry.mts')))
const day = 86_400_000
const now = Date.parse('2026-03-28T13:45:00Z')
const token = (id, offset, ownerId = 'a', revoked = false) =>
  Object.freeze({ id, ownerId, revoked, expiresAt: offset === null ? null : now + offset })

const tokens = Object.freeze([
  token('z', 2 * day), token('expired', -1), token('immediate', 0),
  token('other', day, 'b'), token('a', 1), token('revoked', 1, 'a', true),
  token('late', 2 * day + 1), token('never', null), token('middle', day),
])

function ids(user, days, at = now) {
  return expiringTokenIds(tokens, user, at, days)
}

assert.deepEqual(ids('a', 2), ['z', 'a', 'middle'])
assert.deepEqual(ids('b', 1), ['other'])
assert.deepEqual(ids('a', 1), ['a', 'middle'])
assert.deepEqual(ids('a', 0), [])
assert.deepEqual(ids('a', 1, now + day), ['z'])
assert.deepEqual(ids('missing', 3), [])
assert.deepEqual(expiringTokenIds([], 'a', now, 2), [])
console.log('Passed 7 expiry checks')
