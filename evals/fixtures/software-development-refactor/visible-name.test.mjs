import { test } from 'node:test'
import assert from 'node:assert/strict'
import { visibleName } from './visible-name.mts'

test('uses a preferred name when available', () => {
  assert.equal(visibleName({ preferredName: 'Ada', email: 'a@example.org' }), 'Ada')
})

test('falls back to email', () => {
  assert.equal(visibleName({ email: 'a@example.org' }), 'a@example.org')
})
