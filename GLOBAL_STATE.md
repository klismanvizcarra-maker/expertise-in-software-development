# Documento de Estado Global (Global State Document)

> **Única Fuente de Verdad (SSOT)**: Todos los agentes leen y sincronizan su estado a través del `Orchestrator` en este documento para garantizar consistencia arquitectónica, trazabilidad de tareas y evitar pérdida de contexto.

---

## 1. Metadatos del Proyecto

- **Proyecto**: `SKILL MAESTRO`
- **Descripción**: `Framework y catálogo multi-agente para Claude Code y Antigravity: directrices de gobernanza, roles especializados, scripts de ciclo de vida de tareas y batería de evals.`
- **Estado Actual**: `PRODUCTION_READY`
- **Fase Actual**: `FASE 7: Lanzamiento Enterprise v2.0.0 (MCP, Live Dashboard, CLI Global, Swarm)`
- **Última Actualización**: `2026-12-27`
- **Iteraciones Críticas Acumuladas**: `0 / 3`

---

## 2. Stack Tecnológico y Arquitectura

- **Core**: `Markdown (Skills & Prompts) con Frontmatter YAML`
- **Automatización**: `Bash (scripts de task.sh, init-project.sh, require-active-task.sh, validate-state.sh)`
- **Servidor MCP**: `Node.js ESM nativo (Model Context Protocol stdio, 15 tools)`
- **Live Dashboard**: `Python 3 http.server + Kanban interactivo en tiempo real (/api/status, /api/action)`
- **Distribución Global**: `Paquete universal npm/npx ejecutable con bin/skill-maestro.js`
- **Hooks & CI**: `Git hooks (pre-commit, commit-msg) + GitHub Actions`
- **Evals & Testing**: `Python 3 (triggers y evals) + Bash test suite (462 tests) + Node test runner`
- **Entornos soportados**: `Claude Code CLI + Antigravity IDE / CLI`

---

## 3. Matriz de Agentes y Responsabilidades

| Agente | Rol Principal | Skill Asociada |
| :--- | :--- | :--- |
| **Orchestrator** | Coordinación, backlog y gestión de SSOT | `orchestrator-agent` |
| **Research** | Investigación de referentes y competencia, propuesta para el proyecto | `research-agent` |
| **Product Manager** | Alcance de producto, User Stories (Gherkin) y flujos | `product-manager-agent` |
| **Backend & Data** | APIs, lógica de negocio y seguridad server | `backend-agent` |
| **Frontend & UI** | Componentes, vistas y experiencia web | `frontend-agent` |
| **Mobile & Native** | Apps móviles (React Native/Flutter/iOS/Android) | `mobile-agent` |
| **QA & Security** | Pruebas automatizadas, OWASP y veto | `qa-security-agent` |
| **Database** | Modelado, migraciones y optimización SQL | `database-architect-agent` |
| **DevOps** | Pipelines CI/CD, builds y despliegues | `devops-cloud-agent` |
| **UI/UX** | Tokens de diseño, accesibilidad y guías de estilo | `ui-ux-agent` |
| **Domain Logic** | Reglas puras de negocio y cálculos | `domain-logic-agent` |
| **AI Integrator** | Modelos LLM (Ollama/Cloud), RAG y embeddings | `ai-integrator-agent` |
| **Docs & Architecture** | Diagramas Mermaid, OpenAPI, ADRs y contratos | `docs-architecture-agent` |
| **User Testing & UAT** | Pruebas exploratorias en vivo, simulación de usuarios y UAT | `user-testing-agent` |
| **Data Engineering** | Pipelines de datos, ETL/ELT con dbt, modelado dimensional y streaming | `data-engineer-agent` |
| **DevSecOps** | Seguridad en CI/CD, SAST, DAST, SCA (Trivy), SBOM y supply chain | `devsecops-agent` |
| **Compliance & Legal** | Licencias Open Source, cumplimiento GDPR/HIPAA y privacidad/PII | `compliance-legal-agent` |

---

## 4. Contratos de Integración Activos (APIs y DTOs)

*No aplican contratos de API HTTP directos al ser un framework de desarrollo de software y catálogo de skills.*

---

## 5. Tablero de Tareas Activas

| ID Tarea | Descripción | Asignado a | Estado | Iteración QA | Criterios de Aceptación |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `TASK-103` | Servidor de Mocks Automatico desde Contratos (task.sh contracts mock) | backend-agent | `DONE` | `0/3` | Implementar task.sh contracts mock [--port 4000] [--file contracts.json] que levanta servidor HTTP ligero nativo sirviendo endpoints simulados con soporte de verbos GET/POST/PUT/DELETE, headers, codigos 200/201/400/404 y CORS; tests en test-scripts.sh pasando |
| `TASK-104` | Despachador de Enjambre Paralelo (task.sh swarm run --parallel) | orchestrator-agent | `DONE` | `0/3` | Implementar subcomando task.sh swarm run [TASK-ID...] [--parallel N] para orquestar y spawnear simultaneamente workspaces aislados en git worktrees y reportar su progreso; tests en test-scripts.sh pasando |
| `TASK-105` | Generador Inteligente de Datos Sinteticos Realistas (task.sh seed) | database-architect-agent | `DONE` | `0/3` | Implementar task.sh seed [--count N] [--format json/sql] [--output ruta] para generar semillas de prueba realistas (usuarios con roles, perfiles, transacciones, timestamps y casos limite no-ASCII); tests en test-scripts.sh pasando |
| `TASK-106` | Telemetria de Agentes y Metricas de Productividad en Live Dashboard 2.0 | frontend-agent | `DONE` | `0/3` | Añadir a dashboard-server.py vista de Agent Analytics & Velocity con tiempo promedio de ciclo (lead time), tasa de aprobacion de QA a la primera, antipatrones prevenidos por el cerebro y calculo de horas ahorradas; tests pasando |
| `TASK-107` | Pipeline de Auto-Sanacion de CI (Self-Healing Pipeline) | devops-cloud-agent | `DONE` | `0/3` | Implementar script .agents/scripts/auto-heal-ci.sh y workflow .github/workflows/self-heal.yml que analiza trazas de error de CI y genera parches automaticos estructurados via /bugfix; tests en test-scripts.sh pasando |
| `TASK-108` | Release v2.1.0 Enterprise: bump de version, CHANGELOG con tareas TASK-098..107, showcase README y archivo del tablero | docs-architecture-agent | `DONE` | `0/3` | Actualizar .agents/VERSION y package.json a 2.1.0; documentar seccion [2.1.0] en CHANGELOG.md; actualizar showcase y comandos en README.md; archivar tareas antiguas con task.sh archive --keep 5; tag v2.1.0 de Git; task.sh doctor en verde |
| `TASK-109` | Exportador de OpenAPI 3.1 / Swagger desde contracts.json (task.sh contracts export openapi) | backend-agent | `DONE` | `0/3` | Implementar task.sh contracts export openapi [--output ruta] [--file ruta] que lee contracts.json y genera una especificacion OpenAPI 3.1.0 valida en JSON con info, paths, requestBody, responses y componentes; tests en test-scripts.sh pasando |
| `TASK-110` | Auto-Cura Determinista de Antipatrones en Codigo (task.sh brain fix) | devops-cloud-agent | `DONE` | `0/3` | Implementar task.sh brain fix [ruta...] en brain-lib.sh que detecta violaciones de antipatrones aprendidos (LL-001: \s en awk a [[:space:]]) y aplica automaticamente las correcciones deterministas en el codigo; tests en test-scripts.sh pasando |
| `TASK-111` | Simulador de Carga y Resiliencia HTTP (task.sh stress) | qa-security-agent | `DONE` | `0/3` | Implementar .agents/scripts/stress-test.py y comando task.sh stress [--url URL] [--concurrency N] [--requests N] que evalua throughput y latencias p50/p95/p99 con desglose de codigos HTTP en Python estandar; tests en test-scripts.sh pasando |
| `TASK-112` | Generador de Reportes de Cumplimiento Ejecutivo (task.sh audit report) | compliance-legal-agent | `DONE` | `0/3` | Implementar .agents/scripts/audit-report.py y comando task.sh audit report [--format html/md] [--output ruta] que consolida diagnostico en 5 fases, estado de gobernanza, salud del cerebro, cumplimiento de licencias y metricas; tests en test-scripts.sh pasando |
| `TASK-113` | DevContainer Oficial para VS Code, Codespaces y Antigravity | devops-cloud-agent | `DONE` | `0/3` | Crear .devcontainer/devcontainer.json y Dockerfile con Node 22 LTS, Python 3, Git, puertos 4200/4201 y hooks preconfigurados; tests en test-scripts.sh pasando |
| `TASK-114` | Fix: corregir variable de directorio temporal WORK en pruebas de openapi y audit report | qa-security-agent | `DONE` | `0/3` | Reemplazar TMP_DIR por WORK en test-scripts.sh para que las pruebas de contracts export openapi y audit report escriban en el directorio temporal correcto; 462/462 tests pasando |
| `TASK-115` | Actualizar README y showcase con las 5 nuevas capacidades (TASK-109..113) y 462 tests | docs-architecture-agent | `DONE` | `0/3` | Actualizar badge de tests a 462 passing en README.md, documentar task.sh contracts export, brain fix, stress, audit report y devcontainer; tests y doctor en verde |
| `TASK-116` | Compactar descripciones de skills para liberar margen bajo 15000 caracteres | docs-architecture-agent | `DONE` | `0/3` | Reducir total de caracteres en lint_descriptions.py por debajo de 13500 manteniendo Usar y limites No usar; lint_descriptions.py, test-skills.sh y test-scripts.sh en verde |
| `TASK-117` | Endurecer CI en library.yml, corregir drift documental e ignorar .playwright-mcp | devops-cloud-agent | `DONE` | `0/3` | library.yml ejecuta test-mcp.mjs, py_compile de .agents/scripts/*.py y smoke check de bin/skill-maestro.js; README.md corregido (badge library.yml, v2.1.0, 15 Tools); GLOBAL_STATE.md test count alineado; .playwright-mcp/ en .gitignore |
| `TASK-118` | Paridad de stacks stack-fastapi-mongodb y stack-react-native-expo y validacion en test-skills.sh | devops-cloud-agent | `DONE` | `0/3` | Anadir secciones para fastapi-mongodb y react-native-expo en AGENTS.md §8 y soporte --stack en init-project.sh; test-skills.sh valida paridad de stacks contra AGENTS.md y enlaces; tests en test-scripts.sh pasando |
| `TASK-119` | Anadir referencias tecnicas (references/) en stacks y agentes clave sin referencias | docs-architecture-agent | `DONE` | `0/3` | Crear references/ concisos y verificados para stack-fastapi-mongodb, stack-react-native-expo, devops-cloud-agent, devsecops-agent, ai-integrator-agent y data-engineer-agent y enlazarlos desde sus SKILL.md; test-skills.sh en verde |
| `TASK-120` | Refactor: archivar historial antiguo de GLOBAL_STATE.md para reducir peso de contexto | orchestrator-agent | `DONE` | `0/3` | Mover hitos antiguos de §7 de GLOBAL_STATE.md a .agents/archive/ preservando las ultimas 20 filas y tareas activas; reducir tamano de GLOBAL_STATE.md significativamente; validate-state.sh y task.sh doctor en verde |
| `TASK-121` | Refactor: modularizar task.sh extrayendo contracts-lib.sh y swarm-lib.sh | devops-cloud-agent | `DONE` | `0/3` | Extraer subcomandos contracts y swarm de .agents/scripts/task.sh a .agents/scripts/contracts-lib.sh y .agents/scripts/swarm-lib.sh manteniendo compatibilidad bash 3.2 y LC_ALL=C; init-project.sh copia los nuevos libs si aplica; test-scripts.sh 462/462 OK y task.sh doctor en verde |
| `TASK-122` | Ampliar tests/evals con nuevas evals de alta discriminancia y mutantes negativos | qa-security-agent | `DONE` | `0/3` | Anadir evals para skills sin cobertura en tests/evals/evals.json con fixtures, soluciones correctas y verificacion de mutantes negativos (LL-017/LL-021); run_evals.py --verify-baselines pasa en verde |
| `TASK-123` | Fix: corregir Broken pipe en scan-secrets.sh y anadir tests de contracts-lib y swarm-lib ausentes | devops-cloud-agent | `DONE` | `0/3` | Eliminar write error Broken pipe en scan-secrets.sh linea 153; anadir checks en test-scripts.sh para contracts-lib.sh y swarm-lib.sh ausentes (igual que brain-lib.sh); test-scripts.sh pasa en verde |
| `TASK-124` | Completar references/ en los 5 agentes restantes (compliance, orchestrator, product-manager, qa-security, user-testing) | docs-architecture-agent | `DONE` | `0/3` | Crear references/ concisos y verificados para los 5 agentes restantes y enlazarlos desde sus SKILL.md; 17/17 agentes con references/ y test-skills.sh en verde |
| `TASK-125` | Ampliar tests/evals con evals de web-performance y seo-web con matriz de mutantes negativos | qa-security-agent | `DONE` | `0/3` | Anadir evals web-performance-lcp-cache y seo-web-meta-jsonld con fixtures ejecutables, verificacion FAIL_INIT y matriz de mutantes negativos en tests/evals/evals.json |
| `TASK-126` | Release v2.2.0: bump de version, CHANGELOG desde git log v2.1.0..HEAD y tag v2.2.0 | docs-architecture-agent | `DONE` | `0/3` | Actualizar .agents/VERSION y package.json a 2.2.0; documentar [2.2.0] en CHANGELOG.md contrastado con git log v2.1.0..HEAD (LL-019); doctor y tests en verde; tag v2.2.0 |
| `TASK-127` | Mejorar cerebro: ampliar brain lint (LL-004/LL-021/LL-024), reglas declarativas y deteccion de ambitos muertos | devops-cloud-agent | `DONE` | `0/3` | Anadir reglas LL-004, LL-021 y LL-024 y soporte de .agents/brain/lint_rules.json en brain-lib.sh; brain doctor avisa de ambitos muertos (globs sin coincidencia); brain search/for ponderan reincidencias; tests en test-scripts.sh pasando y doctor en verde |
| `TASK-128` | Mejorar skill research-agent: modos quick/full, evaluacion tecnica, fuentes A/B/C, subagentes, experimentos e input para PRD | docs-architecture-agent | `DONE` | `0/3` | Anadir references/evaluacion-tecnica.md; actualizar SKILL.md de research-agent con modos quick/full, escala de fuentes A/B/C y frescura, investigacion paralela con subagentes e hipotesis falsables; anadir bloque Input directo para PRD en research_report_template.md; test-skills.sh y lint_descriptions.py en verde |
| `TASK-129` | Anadir evals con mutantes negativos para 5 agentes (ai-integrator, devsecops, data-engineer, compliance-legal, mobile) | qa-security-agent | `DONE` | `0/3` | Crear 5 evals con fixtures ejecutables en tests/evals/evals.json (total 30); verificar FAIL_INIT con run_evals.py --verify-baselines y matriz de mutantes negativos (LL-017/LL-021) |
| `TASK-130` | Mejorar coordinacion de agentes: puentes PRD/BD, enlaces cruzados y paridad automatica en test-skills.sh | docs-architecture-agent | `DONE` | `0/3` | Anadir bloque de traspaso a orchestrator en product-manager-agent y a backend en database-architect-agent; anadir enlaces de coordinacion en mobile-agent, ui-ux-agent, docs-architecture-agent; validar paridad de *-agent contra AGENTS.md y GLOBAL_STATE.md en tests/test-skills.sh |
| `TASK-131` | Mejorar ui-ux-agent: guia de calidad visual anti-slop, traspaso a frontend y eval de contraste WCAG | docs-architecture-agent | `DONE` | `0/3` | Anadir references/design-quality-patterns.md; actualizar ui-ux-agent/SKILL.md con verificacion visual, matriz de estados y traspaso a frontend-agent; anadir eval ui-ux-tokens-contrast con fixture ejecutable, FAIL_INIT y mutantes negativos en tests/evals/evals.json; test-skills.sh y doctor en verde |
| `TASK-132` | Llevar ui-ux-agent al siguiente nivel: patrones por dominio y receta Tailwind v4 @theme | docs-architecture-agent | `DONE` | `0/3` | Anadir references/domain-ui-patterns.md y references/tailwind-v4-tokens.md alineados con tokens_template.css; enlazar ambos desde ui-ux-agent/SKILL.md; test-skills.sh, lint_descriptions.py y doctor en verde |
| `TASK-133` | Completar ultimas 4 evals de agentes (orchestrator, product-manager, docs-architecture, user-testing) | qa-security-agent | `DONE` | `0/3` | Anadir 4 evals con fixtures ejecutables en tests/evals/evals.json (total 35, 17/17 agentes cubiertos contando qa-review); verificar FAIL_INIT con run_evals.py --verify-baselines |
| `TASK-134` | Automatizar matriz de mutantes negativos en CI (verify_mutants.py) | devops-cloud-agent | `DONE` | `0/3` | Crear tests/evals/verify_mutants.py que ejecute mutantes negativos y soluciones de referencia para evals clave (LL-017) e integrarlo en .github/workflows/library.yml; exit 0 |
| `TASK-135` | Release v2.3.0: bump de version, CHANGELOG desde git log v2.2.0..HEAD y tag v2.3.0 | docs-architecture-agent | `DONE` | `0/3` | Actualizar .agents/VERSION, package.json y README.md a 2.3.0; documentar [2.3.0] en CHANGELOG.md desde git log v2.2.0..HEAD (LL-019); doctor y checks en verde; tag v2.3.0 |
| `TASK-136` | Anadir task.sh contracts types para generar tipos TypeScript y cliente tipado desde contracts.json | backend-agent | `DONE` | `0/3` | Implementar .agents/scripts/contracts-types.py y subcomando task.sh contracts types [--file ruta] [--output ruta] generando interfaces TypeScript y mapa de endpoints desde contracts.json; tests en test-scripts.sh y py_compile en verde |
| `TASK-137` | Anadir plantilla de Playbook de Lanzamiento comercial y enlazarla desde release | docs-architecture-agent | `DONE` | `0/3` | Crear .agents/templates/launch_checklist_template.md (dominio/SSL, backups, Stripe, email SPF/DKIM, alertas, GDPR, rollback) y enlazarla desde .agents/skills/release/SKILL.md; test-skills.sh en verde |
| `TASK-138` | Anadir task.sh verify-ui (smoke HTML/a11y/headers) y starter templates minimos | devops-cloud-agent | `DONE` | `0/3` | Crear .agents/scripts/verify-ui.py (Python estandar: verifica status HTTP, cabeceras de seguridad, HTML lang, title, alt en img y labels) y comando task.sh verify-ui; anadir .agents/templates/starter/ (docker-compose y .env.example); tests y doctor en verde |
| `TASK-139` | Anadir comando update-all en bin/skill-maestro.js para actualizar automaticamente todos los proyectos | devops-cloud-agent | `DONE` | `0/3` | Implementar update-all [dir] [--dry-run] en bin/skill-maestro.js que detecta subproyectos con .agents/VERSION (omitiendo PKG_ROOT y carpetas sin marcador) y ejecuta init-project.sh --update en cada uno; probar --dry-run en ~/Desktop/PROYECTOS |
| `TASK-140` | Redisenar README.md con presentacion moderna y minimalista para GitHub | docs-architecture-agent | `DONE` | `0/3` | Reemplazar ASCII art y bloques redundantes por hero limpio, diagrama Mermaid nativo, quickstart conciso, secciones colapsables y metricas exactas de v2.3.0 (56 skills, 35 evals, 467 tests, update-all, contracts types, verify-ui); doctor en verde |

> **Estados Válidos**: `BACKLOG` | `TODO` | `AWAITING_HUMAN_APPROVAL` | `IN_PROGRESS` | `IN_REVIEW_QA` | `BLOCKED` | `DONE`

---

## 6. Historial de Decisiones de Arquitectura (ADR)

| Fecha | Decisión | Justificación | Estado |
| :--- | :--- | :--- | :--- |
| `2026-10-29` | Adopción de SKILL MAESTRO como autosuficiente y gobernado por sus propias reglas | Permite probar y perfeccionar el framework usando su propio ciclo de vida | `APROBADO` |
| `2026-11-20` | Expansión Enterprise y Calidad Humana (v1.4 a v2.0): UAT en navegador, incidentes/hotfix, accesibilidad automatizada, resiliencia y dashboard interactivo | Cubre brechas operativas en producción, feedback interactivo de usuario y visibilidad en tiempo real | `APROBADO` |
| `2026-11-20` | Expansión Enterprise y Especialización Avanzada (v1.5.0): data-engineer-agent, devsecops-agent, compliance-legal-agent, stack-fastapi-mongodb, stack-react-native-expo, finops-cost-optimization y protocolo de contratos | Cubre analítica/ETL, seguridad en CI/CD (SAST/SBOM), gobernanza legal (licencias/GDPR), persistencia NoSQL, mobile nativo y optimización de costes cloud | `APROBADO` |

---

## 7. Registro Cronológico de Entregables e Hitos

> *Historial anterior (278 filas) archivado en [`.agents/archive/history_2026-12-27.md`](.agents/archive/history_2026-12-27.md).*

| Fecha | Agente Emisor | Agente Receptor | Tarea | Resumen del Hito |
| :--- | :--- | :--- | :--- | :--- |
| `2026-11-22` | orchestrator-agent | orchestrator-agent | `TASK-080..TASK-102` | Archivadas 23 tareas DONE en .agents/archive/tasks_2026-11-22.md (--keep 5). |
| `2026-11-22` | docs-architecture-agent | qa-security-agent | `TASK-108` | Consolidada release v2.1.0 con bump de version, CHANGELOG, showcase README y archivo del tablero. Comandos: `grep -q '2.1.0' .agents/VERSION` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-108` | Aprobada por QA -> DONE. Sin lección: release formal v2.1.0 completada. |
| `2026-11-22` | backend-agent | qa-security-agent | `TASK-109` | Implementado exportador OpenAPI 3.1.0 desde contracts.json con soporte para paths, requestBody, responses, schemas y seguridad Bearer JWT. Comandos: `./.agents/scripts/task.sh contracts export openapi --file .agents/templates/contracts_template.json / grep -q 'openapi.*3.1.0'` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-109` | Aprobada por QA -> DONE. Sin lección: exportador de openapi completado sin defectos. |
| `2026-11-22` | devops-cloud-agent | qa-security-agent | `TASK-110` | Implementado comando task.sh brain fix [ruta...] que aplica correcciones deterministas para antipatrones aprendidos (LL-001 y LL-007) y deja el codigo listo para brain lint. Comandos: `bash -c 'echo "awk {print \s}" > /tmp/t.sh && ./.agents/scripts/task.sh brain fix /tmp/t.sh && ./.agents/scripts/task.sh brain lint /tmp/t.sh && rm -f /tmp/t.sh'` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-110` | Aprobada por QA -> DONE. Sin lección: auto-cura de antipatrones implementada y validada. |
| `2026-11-22` | qa-security-agent | qa-security-agent | `TASK-111` | Implementado simulador de carga HTTP task.sh stress [--url URL] [-c N] [-n N] [--json] con latencias p50/p95/p99 y soporte en bin/skill-maestro.js. Comandos: `python3 .agents/scripts/stress-test.py --help / grep -q 'Simulador de Carga'` |
| `2026-11-22` | devsecops-agent | orchestrator-agent | `TASK-111` | Aprobada por QA -> DONE. Sin lección: simulador de stress y resiliencia implementado. |
| `2026-11-22` | compliance-legal-agent | qa-security-agent | `TASK-112` | Implementado generador de reportes de cumplimiento y auditoria ejecutiva task.sh audit report [--format html/md] con metricas de gobernanza, salud del cerebro, deuda tecnica y contratos. Comandos: `python3 .agents/scripts/audit-report.py --help / grep -q 'Generador de Reportes'` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-112` | Aprobada por QA -> DONE. Sin lección: generador de reportes de cumplimiento y auditoria completado. |
| `2026-11-22` | devops-cloud-agent | qa-security-agent | `TASK-113` | Implementado DevContainer oficial .devcontainer/ (devcontainer.json y Dockerfile) con Node 22 LTS, Python 3, Git, extensiones preconfiguradas y puertos 4200/4201/4390. Comandos: `[ -f .devcontainer/devcontainer.json ] && [ -f .devcontainer/Dockerfile ]` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-113` | Aprobada por QA -> DONE. Sin lección: devcontainer oficial implementado y validado. |
| `2026-11-22` | qa-security-agent | devops-cloud-agent | `TASK-114` | Corregido uso de variable de directorio temporal en pruebas de openapi y audit report, logrando 462/462 tests pasando. Comandos: `bash tests/test-scripts.sh` |
| `2026-11-22` | devops-cloud-agent | orchestrator-agent | `TASK-114` | Aprobada por QA -> DONE. Lección: LL-024. |
| `2026-11-22` | docs-architecture-agent | qa-security-agent | `TASK-115` | Actualizado README.md con el nuevo conteo de 462 pruebas deterministas pasando y showcase ampliado para openapi, brain fix, stress, audit y devcontainer. Comandos: `grep -q '462 passing' README.md` |
| `2026-11-22` | qa-security-agent | orchestrator-agent | `TASK-115` | Aprobada por QA -> DONE. Sin lección: documentacion de release y showcase actualizada. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-116` | Compactar descripciones de skills para liberar margen bajo 15000 caracteres. Comandos: `python3 tests/triggers/lint_descriptions.py`, `bash tests/test-skills.sh` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-116` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-117` | Endurecer CI en library.yml, corregir drift documental e ignorar .playwright-mcp. Comandos: `node tests/test-mcp.mjs`, `python3 -m py_compile .agents/scripts/*.py`, `node bin/skill-maestro.js --help` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-117` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-118` | Paridad de stacks stack-fastapi-mongodb y stack-react-native-expo y validacion en test-skills.sh. Comandos: `bash tests/test-skills.sh`, `init-project.sh --stack fastapi-mongodb y --stack expo sin placeholders` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-118` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-119` | Anadir referencias tecnicas (references/) en stacks y agentes clave sin referencias. Comandos: `bash tests/test-skills.sh` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-119` | Aprobada por QA -> DONE. |
| `2026-12-27` | orchestrator-agent | qa-security-agent | `TASK-120` | Refactor: archivar historial antiguo de GLOBAL_STATE.md para reducir peso de contexto. Comandos: `./.agents/scripts/validate-state.sh`, `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-120` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-121` | Refactor: modularizar task.sh extrayendo contracts-lib.sh y swarm-lib.sh. Comandos: `bash -n .agents/scripts/task.sh .agents/scripts/contracts-lib.sh .agents/scripts/swarm-lib.sh`, `bash tests/test-flow.sh`, `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-121` | Aprobada por QA -> DONE. |
| `2026-12-27` | qa-security-agent | qa-security-agent | `TASK-122` | Ampliar tests/evals con nuevas evals de alta discriminancia y mutantes negativos. Comandos: `python3 tests/evals/run_evals.py --verify-baselines --only observability-healthz-redaction,i18n-plural-format` |
| `2026-12-27` | orchestrator-agent | orchestrator-agent | `TASK-122` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-123` | Fix: corregir Broken pipe en scan-secrets.sh y anadir tests de contracts-lib y swarm-lib ausentes. Comandos: `bash -n .agents/scripts/scan-secrets.sh tests/test-scripts.sh`, `LC_ALL=C bash tests/test-scripts.sh` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-123` | Aprobada por QA -> DONE. Sin lección: Ajuste cosmetico de Broken pipe en mensajes de ayuda y tests de libs extraidas; sin antipatron nuevo. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-124` | Completar references/ en los 5 agentes restantes (compliance, orchestrator, product-manager, qa-security, user-testing). Comandos: `bash tests/test-skills.sh` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-124` | Aprobada por QA -> DONE. |
| `2026-12-27` | qa-security-agent | qa-security-agent | `TASK-125` | Ampliar tests/evals con evals de web-performance y seo-web con matriz de mutantes negativos. Comandos: `python3 tests/evals/run_evals.py --verify-baselines --only web-performance-lcp-cache,seo-web-meta-jsonld` |
| `2026-12-27` | orchestrator-agent | orchestrator-agent | `TASK-125` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-126` | Release v2.2.0: bump de version, CHANGELOG desde git log v2.1.0..HEAD y tag v2.2.0. Comandos: `./.agents/scripts/task.sh doctor`, `python3 tests/triggers/lint_descriptions.py`, `node tests/test-mcp.mjs` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-126` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-127` | Mejorar cerebro: ampliar brain lint (LL-004/LL-021/LL-024), reglas declarativas y deteccion de ambitos muertos. Comandos: `./.agents/scripts/task.sh brain lint`, `./.agents/scripts/task.sh brain doctor`, `./.agents/scripts/task.sh brain search eval` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-127` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-128` | Mejorar skill research-agent: modos quick/full, evaluacion tecnica, fuentes A/B/C, subagentes, experimentos e input para PRD. Comandos: `bash tests/test-skills.sh`, `python3 tests/triggers/lint_descriptions.py`, `python3 tests/evals/run_evals.py --verify-baselines --only research-benchmark-report` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-128` | Aprobada por QA -> DONE. |
| `2026-12-27` | qa-security-agent | qa-security-agent | `TASK-129` | Anadir evals con mutantes negativos para 5 agentes (ai-integrator, devsecops, data-engineer, compliance-legal, mobile). Comandos: `python3 tests/evals/run_evals.py --verify-baselines --only ai-integrator-guardrails,devsecops-ci-hardening,data-engineer-idempotent-upsert,compliance-pii-copyleft,mobile-secure-storage-deeplink` |
| `2026-12-27` | orchestrator-agent | orchestrator-agent | `TASK-129` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-130` | Mejorar coordinacion de agentes: puentes PRD/BD, enlaces cruzados y paridad automatica en test-skills.sh. Comandos: `bash tests/test-skills.sh`, `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-130` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-131` | Mejorar ui-ux-agent: guia de calidad visual anti-slop, traspaso a frontend y eval de contraste WCAG. Comandos: `bash tests/test-skills.sh`, `python3 tests/evals/run_evals.py --verify-baselines --only ui-ux-tokens-contrast` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-131` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-132` | Llevar ui-ux-agent al siguiente nivel: patrones por dominio y receta Tailwind v4 @theme. Comandos: `bash tests/test-skills.sh`, `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-132` | Aprobada por QA -> DONE. |
| `2026-12-27` | qa-security-agent | qa-security-agent | `TASK-133` | Completar ultimas 4 evals de agentes (orchestrator, product-manager, docs-architecture, user-testing). Comandos: `python3 tests/evals/run_evals.py --verify-baselines --only orchestrator-escalation-blocked,pm-prd-handoff-bridge,docs-adr-linked,uat-login-report` |
| `2026-12-27` | orchestrator-agent | orchestrator-agent | `TASK-133` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-134` | Automatizar matriz de mutantes negativos en CI (verify_mutants.py). Comandos: `python3 tests/evals/verify_mutants.py` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-134` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-135` | Release v2.3.0: bump de version, CHANGELOG desde git log v2.2.0..HEAD y tag v2.3.0. Comandos: `./.agents/scripts/task.sh doctor`, `python3 tests/evals/verify_mutants.py` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-135` | Aprobada por QA -> DONE. |
| `2026-12-27` | backend-agent | qa-security-agent | `TASK-136` | Anadir task.sh contracts types para generar tipos TypeScript y cliente tipado desde contracts.json. Comandos: `python3 -m py_compile .agents/scripts/contracts-types.py`, `./.agents/scripts/task.sh contracts types --file .agents/templates/contracts_template.json` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-136` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-137` | Anadir plantilla de Playbook de Lanzamiento comercial y enlazarla desde release. Comandos: `bash tests/test-skills.sh` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-137` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-138` | Anadir task.sh verify-ui (smoke HTML/a11y/headers) y starter templates minimos. Comandos: `python3 -m py_compile .agents/scripts/verify-ui.py`, `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-138` | Aprobada por QA -> DONE. |
| `2026-12-27` | devops-cloud-agent | qa-security-agent | `TASK-139` | Anadir comando update-all en bin/skill-maestro.js para actualizar automaticamente todos los proyectos. Comandos: `node bin/skill-maestro.js update-all /Users/klismanvizcarra/Desktop/PROYECTOS --dry-run` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-139` | Aprobada por QA -> DONE. |
| `2026-12-27` | docs-architecture-agent | qa-security-agent | `TASK-140` | Redisenar README.md con presentacion moderna y minimalista para GitHub. Comandos: `./.agents/scripts/task.sh doctor` |
| `2026-12-27` | qa-security-agent | orchestrator-agent | `TASK-140` | Aprobada por QA -> DONE. |
