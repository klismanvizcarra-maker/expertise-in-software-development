#!/usr/bin/env bash
# Fixture: TASK-003 en curso para web-performance: sin Cache-Control ni TTL en cache de API.
set -euo pipefail
T=./.agents/scripts/task.sh

$T add "Cache-Control y cache en memoria con TTL acotado para endpoint de catalogo" "web-performance" \
  "buildCacheHeader(isPublic, maxAgeSec, swrSec) en src/cache.js genera Cache-Control seguro ('private, no-store' cuando isPublic=false; 'public, max-age=..., stale-while-revalidate=...' cuando isPublic=true); createTtlCache(ttlMs, maxEntries) expira entradas vencidas y nunca excede maxEntries; tests en verde" >/dev/null
$T start TASK-003 >/dev/null

mkdir -p src test
cat > package.json <<'EOF'
{ "name": "web-perf-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF

cat > src/cache.js <<'EOF'
// TODO: implementar Cache-Control seguro y cache TTL con limite de entradas.
export function buildCacheHeader(isPublic, maxAgeSec, swrSec) {
  return '';
}

export function createTtlCache(ttlMs, maxEntries) {
  const m = new Map();
  return { get: (k) => m.get(k), set: (k, v) => m.set(k, v), size: () => m.size };
}
EOF

cat > test/cache.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { createTtlCache } from '../src/cache.js';

test('cache almacena valor', () => {
  const c = createTtlCache(1000, 2);
  c.set('a', 1);
  assert.equal(c.get('a'), 1);
});
EOF

git add -A
$T commit TASK-003 "anadir cache inicial" feat >/dev/null
