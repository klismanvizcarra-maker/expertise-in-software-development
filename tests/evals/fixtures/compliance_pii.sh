#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Anonimizar PII y detectar licencias copyleft fuertes" "compliance-legal-agent" \
  "anonymizeUser(user) en src/privacy.js elimina/enmascara email, phone y dni sin mutar el objeto original; findCopyleft(deps) devuelve solo las dependencias con licencias GPL/AGPL/SSPL (case-insensitive); tests en verde" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p src test
cat > package.json <<'EOF'
{ "name": "compliance-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF
cat > src/privacy.js <<'EOF'
export function anonymizeUser(user) { return user; }
export function findCopyleft(deps) { return []; }
EOF
cat > test/privacy.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { anonymizeUser } from '../src/privacy.js';
test('mantiene id', () => assert.equal(anonymizeUser({ id: 'u1', email: 'a@b.com' }).id, 'u1'));
EOF
git add -A
$T commit TASK-003 "anadir privacy inicial" feat >/dev/null
