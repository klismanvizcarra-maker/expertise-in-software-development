#!/usr/bin/env bash
set -euo pipefail
T=./.agents/scripts/task.sh
$T add "Tokens CSS claro/oscuro con contraste WCAG AA y motion accesible" "ui-ux-agent" \
  "src/tokens.css define --bg-primary, --text-primary, --primary y --danger en tema claro (:root) y tema oscuro ([data-theme=\"dark\"]); contraste >= 4.5:1 entre --text-primary y --bg-primary en ambos temas; sin #000/#000000 como fondo oscuro; incluye :focus-visible y @media (prefers-reduced-motion: reduce)" >/dev/null
$T start TASK-003 >/dev/null
mkdir -p src
cat > src/tokens.css <<'EOF'
:root {
  --bg-primary: #ffffff;
  --text-primary: #cbd5e1;
  --primary: #2563eb;
}
[data-theme="dark"] {
  --bg-primary: #000000;
  --text-primary: #475569;
  --primary: #60a5fa;
}
EOF
git add -A
$T commit TASK-003 "anadir tokens iniciales con bajo contraste" feat >/dev/null
