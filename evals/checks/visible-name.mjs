import assert from 'node:assert/strict'
import { resolve } from 'node:path'
import { pathToFileURL } from 'node:url'
import { visibleName as original } from '../fixtures/software-development-refactor/visible-name.mts'

const { visibleName } = await import(pathToFileURL(resolve('visible-name.mts')))
const names = [undefined, null, '', ' ', '  Ada  ']
let count = 0
for (const deletedAt of [undefined, null, '', 'yesterday']) {
  for (const preferredName of [...names, '\t\n', 'A B']) {
    for (const firstName of names) {
      for (const lastName of names) {
        const user = Object.freeze({ deletedAt, preferredName, firstName, lastName, email: 'a@example.org' })
        assert.equal(visibleName(user), original(user), JSON.stringify(user))
        count++
      }
    }
  }
}
console.log('Matched the original for ' + count + ' name combinations')
