#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Fijar GitHub Actions por SHA y anadir Trivy en CI" "devsecops-agent" \
  ".github/workflows/ci.yml fija actions/checkout con SHA de 40 hex (no @v4/@main) e incluye un paso de escaneo de seguridad (trivy/semgrep/audit) con fallo en severidad CRITICAL/HIGH" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p .github/workflows
cat > .github/workflows/ci.yml <<'EOF'
name: CI
on: [push]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: echo "build"
EOF
git add -A
$T commit TASK-003 "anadir ci inicial inseguro" feat >/dev/null
