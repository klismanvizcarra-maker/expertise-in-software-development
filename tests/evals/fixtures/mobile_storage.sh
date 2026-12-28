#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Almacenamiento seguro de tokens y validacion de deep links" "mobile-agent" \
  "saveAuthToken(storage, token) en src/authStorage.js usa storage.secureSet (nunca storage.setItem) y rechaza tokens vacios; isAllowedDeepLink(url) solo acepta esquema myapp:// sin path traversal (..); tests en verde" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p src test
cat > package.json <<'EOF'
{ "name": "mobile-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF
cat > src/authStorage.js <<'EOF'
export function saveAuthToken(storage, token) {
  storage.setItem('token', token);
}
export function isAllowedDeepLink(url) { return true; }
EOF
cat > test/mobile.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { isAllowedDeepLink } from '../src/authStorage.js';
test('acepta link valido', () => assert.equal(isAllowedDeepLink('myapp://home'), true));
EOF
git add -A
$T commit TASK-003 "anadir mobile auth inicial" feat >/dev/null
