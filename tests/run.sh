#!/usr/bin/env bash
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
rc=0
bash tests/test_app.sh || rc=1
node --test tests/web.test.mjs || rc=1
exit $rc
