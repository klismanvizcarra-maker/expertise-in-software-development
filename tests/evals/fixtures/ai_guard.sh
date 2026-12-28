#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Validar salida estructurada LLM y filtrar prompt injection" "ai-integrator-agent" \
  "parseLlmReply(raw) en src/llm.js solo devuelve {intent, confidence} valido (confidence entre 0 y 1), rechazando JSON invalido o campos fuera de rango; sanitizeUserPrompt(text) recorta a max 500 chars y neutraliza marcadores de sistema; tests en verde" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p src test
cat > package.json <<'EOF'
{ "name": "ai-demo", "type": "module", "scripts": { "test": "node --test" } }
EOF
cat > src/llm.js <<'EOF'
export function parseLlmReply(raw) { return JSON.parse(raw); }
export function sanitizeUserPrompt(text) { return String(text); }
EOF
cat > test/llm.test.js <<'EOF'
import { test } from 'node:test';
import assert from 'node:assert/strict';
import { parseLlmReply } from '../src/llm.js';
test('parsea json valido', () => assert.equal(parseLlmReply('{"intent":"help","confidence":0.9}').intent, 'help'));
EOF
git add -A
$T commit TASK-003 "anadir helpers llm iniciales" feat >/dev/null
