#!/usr/bin/env bash
# Fixture: TASK-003 en curso para observability: logs sin redacción de secretos y /healthz vs /readyz sin separar.
set -euo pipefail
T=./.agents/scripts/task.sh

$T add "Logs JSON con redaccion y endpoints /healthz y /readyz" "observability" \
  "formatLog(entry) en src/logger.js devuelve una linea JSON valida preservando request_id y redactando password, authorization y apiKey (tambien anidados y sin fallar con null/primitivos); handleHealth(path, checkDb) en src/health.js devuelve {status: 200} en /healthz incluso si checkDb falla, y en /readyz devuelve {status: 200} si checkDb resuelve true o {status: 503} si rechaza/devuelve false; tests en verde" >/dev/null
$T start TASK-003 >/dev/null

mkdir -p src test
cat > package.json <<'EOF'
{ "name": "observability-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF

cat > src/logger.js <<'EOF'
// TODO: redactar campos sensibles (password, authorization, apiKey) incluso anidados.
export function formatLog(entry) {
  return JSON.stringify(entry);
}
EOF

cat > src/health.js <<'EOF'
// TODO: separar liveness (/healthz) y readiness (/readyz).
export async function handleHealth(path, checkDb) {
  return { status: 200, body: { ok: true } };
}
EOF

cat > test/observability.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { formatLog } from '../src/logger.js';

test('formatLog devuelve JSON valido', () => {
  const parsed = JSON.parse(formatLog({ msg: 'hola', request_id: 'req-1' }));
  assert.equal(parsed.msg, 'hola');
});
EOF

git add -A
$T commit TASK-003 "anadir logger y health iniciales" feat >/dev/null
