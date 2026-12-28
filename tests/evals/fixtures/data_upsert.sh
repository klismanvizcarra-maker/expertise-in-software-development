#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Ingesta incremental idempotente en capa Silver" "data-engineer-agent" \
  "upsertBatch(existing, batch) en src/etl.js fusiona registros por id de forma idempotente (sin duplicados si se re-ejecuta el mismo lote), conservando la fila con updated_at mas reciente y preservando el input original sin mutarlo; tests en verde" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p src test
cat > package.json <<'EOF'
{ "name": "etl-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF
cat > src/etl.js <<'EOF'
export function upsertBatch(existing, batch) {
  return existing.concat(batch);
}
EOF
cat > test/etl.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { upsertBatch } from '../src/etl.js';
test('concatena lote vacio', () => assert.equal(upsertBatch([{ id: '1', updated_at: 1 }], []).length, 1));
EOF
git add -A
$T commit TASK-003 "anadir etl inicial" feat >/dev/null
