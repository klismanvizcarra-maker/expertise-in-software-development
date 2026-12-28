<div align="center">

# SKILL MAESTRO

**Sistema operativo multi-agente para Claude Code y Antigravity.**  
17 roles especializados · 56 skills · MCP v2 · QA independiente · memoria persistente.

[![CI](https://github.com/klismanvizcarra-maker/expertise-in-software-development/actions/workflows/library.yml/badge.svg)](https://github.com/klismanvizcarra-maker/expertise-in-software-development/actions/workflows/library.yml)
![Version](https://img.shields.io/badge/version-v2.3.0-0f172a?style=flat-square)
![Tests](https://img.shields.io/badge/tests-467%20passing-10b981?style=flat-square)
![Skills](https://img.shields.io/badge/skills-56-4f46e5?style=flat-square)
![License](https://img.shields.io/badge/license-MIT-64748b?style=flat-square)

[Inicio rápido](#inicio-rápido) · [Flujo de trabajo](#flujo-de-trabajo) · [Agentes](#agentes-y-capacidades) · [CLI](#comandos-principales) · [Verificación](#verificación)

</div>

---

Convierte a tu asistente de IA en un equipo de ingeniería coordinado con **cero código sin tarea**, **revisión independiente con veto**, **contratos compartidos** (`contracts.json`) y un **cerebro persistente** que detecta antipatrones aprendidos antes de que se repitan.

| Pilar | En qué consiste |
| :--- | :--- |
| **Gobernanza** | `AGENTS.md` + `GLOBAL_STATE.md` como única fuente de verdad y ramas aisladas por tarea. |
| **Calidad** | Veto independiente de `qa-security-agent`, escáner de secretos y límite anti-deadlock `3/3`. |
| **Memoria** | `BRAIN.md` + `lessons_learned.md` con ámbitos por glob, reglas declarativas (`lint_rules.json`) y ranking por reincidencia. |
| **Ejecución** | Servidor MCP v2 (`stdio` / `SSE`, 15 tools), Live Dashboard, enjambres con `git worktree` y generadores de contratos. |

---

## Inicio rápido

Compatible con **macOS**, **Linux** y **Windows (WSL 2)**.

```bash
# Inicializar un proyecto nuevo (asistente interactivo)
npx skill-maestro init

# O con parámetros directos
npx skill-maestro init "Mi App" ./mi-app --stack nextjs --lang es --ci

# Adoptar un repositorio existente sin reescribir código
npx skill-maestro adopt ./mi-repo

# Actualizar todos los proyectos de una carpeta a la última versión
npx skill-maestro update-all ~/Desktop/PROYECTOS
```

Otras utilidades directas:

```bash
npx skill-maestro kickoff              # Diagnóstico pre-vuelo del entorno
npx skill-maestro serve --port 4200    # Live Dashboard interactivo (SSE)
npx skill-maestro mcp --port 4201      # Servidor MCP v2 (stdio o SSE)
```

---

## Flujo de trabajo

```mermaid
flowchart LR
    U[Requerimiento] --> O[orchestrator-agent]
    O -->|add| T[TODO]
    T -->|start| P[IN_PROGRESS]
    P -->|handoff| Q[IN_REVIEW_QA]
    Q -->|close| D[DONE]
    D -->|merge --no-ff| M[main]
    Q -.->|reject n/3| P
    Q -.->|3/3| B[BLOCKED → Humano]
```

- Cada tarea se trabaja en su propia rama (`feature/`, `fix/` o `refactor/`).
- El autor **nunca** se auto-aprueba: QA ejecuta pruebas y revisión en contexto limpio.
- Los errores y rechazos de QA obligan a registrar una lección aprendida (`LL-XXX`) antes de cerrar.

---

## Agentes y capacidades

- **17 agentes especialistas** (todos con `references/` y evals verificadas)
- **8 stacks** con paridad completa (`angular-express`, `nextjs`, `fastapi-postgres`, `fastapi-mongodb`, `nuxt`, `react-vite`, `nestjs`, `react-native-expo`)
- **19 skills de flujo** (`/iniciar-proyecto`, `/crear-plan`, `/nueva-tarea`, `/bugfix`, `/hotfix`, `/handoff`, `/qa-review`, `/release`, …)
- **12 skills técnicas** (`security-hardening`, `observability`, `payments-stripe`, `seo-web`, `web-performance`, `accessibility-testing`, `resilience-engineering`, `testing-strategy`, `e2e-testing`, `async-jobs`, `i18n`, `finops-cost-optimization`)

<details>
<summary><strong>Ver los 17 agentes especialistas</strong></summary>

| Agente | Rol |
| :--- | :--- |
| `orchestrator-agent` | Coordinación global, tablero Kanban, dependencias y escalamiento `3/3` |
| `product-manager-agent` | PRDs, historias Gherkin y tareas sugeridas |
| `research-agent` | Benchmark de apps/proveedores (`quick`/`full`), fuentes `A/B/C` e input para PRD |
| `backend-agent` | APIs REST/GraphQL, servicios, DTOs, auth y contratos |
| `frontend-agent` | Pantallas web, formularios, estado y estados de carga/vacío/error |
| `mobile-agent` | React Native/Expo, Flutter, Capacitor, navegación, offline y tiendas |
| `database-architect-agent` | Modelado, migraciones reversibles, índices y `EXPLAIN` |
| `domain-logic-agent` | Reglas puras DDD, cálculos críticos y máquinas de estado |
| `ui-ux-agent` | Tokens CSS claro/oscuro, patrones anti-slop, Tailwind v4 `@theme` y contraste WCAG |
| `qa-security-agent` | Verificación independiente, OWASP Top 10 y poder de veto |
| `user-testing-agent` | UAT exploratorio en navegador real (escritorio y móvil) |
| `devops-cloud-agent` | Docker multi-etapa, CI/CD, despliegues y rollback |
| `devsecops-agent` | SAST, SCA/CVEs, SBOM y firma de artefactos |
| `ai-integrator-agent` | LLMs, salidas estructuradas, RAG y defensa ante *prompt injection* |
| `data-engineer-agent` | Pipelines ETL/ELT idempotentes, medallion y dbt |
| `compliance-legal-agent` | Licencias OSS, GDPR/CCPA/HIPAA y anonimización de PII |
| `docs-architecture-agent` | README, diagramas Mermaid, OpenAPI, ADRs y CHANGELOG SemVer |

</details>

---

## Comandos principales

<details>
<summary><strong>Referencia rápida de <code>task.sh</code> y CLI global</strong></summary>

```bash
# Tablero y diagnóstico
./.agents/scripts/task.sh list
./.agents/scripts/task.sh doctor
./.agents/scripts/task.sh serve --port 4200

# Ciclo de vida
./.agents/scripts/task.sh add "<desc>" "<agente>" "<criterios>"
./.agents/scripts/task.sh start TASK-XXX
./.agents/scripts/task.sh handoff TASK-XXX
./.agents/scripts/task.sh reject TASK-XXX "<motivo>"
./.agents/scripts/task.sh close TASK-XXX

# Contratos y verificación de apps
./.agents/scripts/task.sh contracts validate
./.agents/scripts/task.sh contracts mock --port 4390
./.agents/scripts/task.sh contracts export openapi
./.agents/scripts/task.sh contracts types --output src/api/types.ts
./.agents/scripts/task.sh verify-ui --url http://127.0.0.1:3000

# Enjambre paralelo y utilidades
./.agents/scripts/task.sh swarm status
./.agents/scripts/task.sh swarm run TASK-001 TASK-002 --parallel 2
./.agents/scripts/task.sh seed --count 10 --format json
./.agents/scripts/task.sh stress --url http://127.0.0.1:4200/api/status -c 5 -n 50
./.agents/scripts/task.sh audit report --format html

# Cerebro y memoria persistente
./.agents/scripts/task.sh brain for TASK-XXX
./.agents/scripts/task.sh brain search <término>
./.agents/scripts/task.sh brain hotspots
./.agents/scripts/task.sh brain lint
./.agents/scripts/task.sh brain fix
```

</details>

---

## Verificación

```bash
./.agents/scripts/task.sh doctor                  # 5/5: estado, cerebro, lint, secretos, skills
LC_ALL=C bash tests/test-scripts.sh               # 467 tests de scripts y hooks
bash tests/test-flow.sh                           # Ciclo completo de vida y veto QA
node tests/test-mcp.mjs                           # Servidor MCP v2 (stdio + SSE)
python3 tests/triggers/lint_descriptions.py       # Presupuesto 11,391 / 15,000 chars
python3 tests/evals/run_evals.py --verify-baselines
python3 tests/evals/verify_mutants.py             # Matriz de mutantes negativos (LL-017)
```

---

<div align="center">

Creado por **Klisman Vizcarra** · [MIT License](https://github.com/klismanvizcarra-maker/expertise-in-software-development) · [CHANGELOG](CHANGELOG.md) · [QUICKSTART](QUICKSTART.md)

</div>
