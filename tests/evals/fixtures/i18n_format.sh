#!/usr/bin/env bash
# Fixture: TASK-003 en curso para i18n: plurales y moneda concatenados a mano.
set -euo pipefail
T=./.agents/scripts/task.sh

$T add "Plurales Intl.PluralRules y formato de moneda por locale" "i18n" \
  "formatMessages(locale, count) en src/i18n.js usa Intl.PluralRules para devolver '0 mensajes'/'1 mensaje'/'5 mensajes' en es y '0 messages'/'1 message'/'5 messages' en en (con fallback a es ante locale desconocido); formatMoney(locale, amount, currency) usa Intl.NumberFormat sin '$' fijo; tests en verde" >/dev/null
$T start TASK-003 >/dev/null

mkdir -p src test
cat > package.json <<'EOF'
{ "name": "i18n-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF

cat > src/i18n.js <<'EOF'
// TODO: reemplazar concatenacion naive por Intl.PluralRules y Intl.NumberFormat.
export function formatMessages(locale, count) {
  return `${count} items`;
}

export function formatMoney(locale, amount, currency) {
  return `$${amount}`;
}
EOF

cat > test/i18n.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { formatMessages } from '../src/i18n.js';

test('formatMessages devuelve texto', () => {
  assert.ok(typeof formatMessages('es', 1) === 'string');
});
EOF

git add -A
$T commit TASK-003 "anadir helpers i18n iniciales" feat >/dev/null
