import { test } from 'node:test'
import assert from 'node:assert/strict'
import { expiringTokenIds } from './expiry.mts'

test('finds an active token expiring soon', () => {
  const token = { id: 'alpha', ownerId: 'me', revoked: false, expiresAt: 2_000 }
  assert.deepEqual(expiringTokenIds([token], 'me', 1_000, 3), ['alpha'])
})
