#!/usr/bin/env sh
set -eu
if [ "$#" -ne 2 ] || [ ! -d "$2" ]; then
  echo 'usage: check_result.sh CASE COMPLETED_FIXTURE_DIRECTORY' >&2
  exit 2
fi

here=$(CDPATH='' cd "$(dirname "$0")" && pwd)
cd "$2"
case "$1" in
  software-development-expiry)
    node --test expiry.test.mjs
    node "$here/checks/expiry.mjs" ;;
  software-development-refactor)
    node --test visible-name.test.mjs
    node "$here/checks/visible-name.mjs" ;;
  software-development-review|fix-loop-critical-only)
    cmp app/models/member.rb "$here/fixtures/software-development-review/app/models/member.rb"
    ruby test/member_search_test.rb
    ruby "$here/checks/member_search.rb" ;;
  *) echo "no executable check for $1" >&2; exit 2 ;;
esac
