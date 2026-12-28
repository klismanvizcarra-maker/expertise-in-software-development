#!/usr/bin/env bash
# Fixture: TASK-003 en curso para seo-web: serializacion JSON-LD vulnerable a </script>.
set -euo pipefail
T=./.agents/scripts/task.sh

$T add "Canonical URL y JSON-LD escapado contra XSS" "seo-web" \
  "buildCanonical(baseUrl, path) en src/seo.js quita query params de tracking (utm_*) y barras duplicadas; serializeJsonLd(data) escapa '<' como \\u003c para evitar inyeccion </script> manteniendo JSON valido al parsear; tests en verde" >/dev/null
$T start TASK-003 >/dev/null

mkdir -p src test
cat > package.json <<'EOF'
{ "name": "seo-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF

cat > src/seo.js <<'EOF'
// TODO: normalizar canonical y escapar JSON-LD contra cierre prematuro de <script>.
export function buildCanonical(baseUrl, path) {
  return baseUrl + path;
}

export function serializeJsonLd(data) {
  return JSON.stringify(data);
}
EOF

cat > test/seo.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { serializeJsonLd } from '../src/seo.js';

test('serializeJsonLd devuelve JSON valido', () => {
  const obj = JSON.parse(serializeJsonLd({ '@type': 'Product', name: 'A' }));
  assert.equal(obj.name, 'A');
});
EOF

git add -A
$T commit TASK-003 "anadir seo inicial" feat >/dev/null
