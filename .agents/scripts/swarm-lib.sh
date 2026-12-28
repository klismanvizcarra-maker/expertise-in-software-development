#!/usr/bin/env bash
# ==============================================================================
# Biblioteca de Enjambre Multi-Agente (Swarm) para task.sh (SKILL MAESTRO)
# Subcomandos: status | list | spawn | clean | merge | run
# Compatible con bash 3.2 (macOS) y GNU bash (Linux).
# ==============================================================================

swarm_cmd() {
  local sub="${1:-status}"
  case "$sub" in
    status|list)
      require_state
      say "${BLUE}${BOLD}=== Enjambre Multi-Agente (Swarm Status) ===${NC}"
      python3 -c '
import subprocess, sys, signal
if hasattr(signal, "SIGPIPE"):
    signal.signal(signal.SIGPIPE, signal.SIG_DFL)

state_file = sys.argv[1]
is_list_only = (sys.argv[2] == "list")

wt_map = {}
try:
    res = subprocess.run(["git", "worktree", "list", "--porcelain"], capture_output=True, text=True)
    current_wt = None
    for line in res.stdout.splitlines():
        if line.startswith("worktree "):
            current_wt = line.split(" ", 1)[1]
        elif line.startswith("branch ") and current_wt:
            b = line.split(" ", 1)[1].replace("refs/heads/", "")
            wt_map[b] = current_wt
            current_wt = None
except Exception:
    pass

branches = []
try:
    res = subprocess.run(["git", "branch", "--format=%(refname:short)"], capture_output=True, text=True)
    branches = [b.strip() for b in res.stdout.splitlines() if b.strip()]
except Exception:
    pass

tasks = []
with open(state_file, "r", encoding="utf-8") as f:
    for line in f:
        line = line.strip()
        if not line.startswith("|"): continue
        parts = [p.strip().replace("`", "") for p in line.split("|")]
        if len(parts) >= 6:
            tid = parts[1]
            desc = parts[2]
            agent = parts[3]
            status = parts[4]
            if tid.startswith("TASK-") and tid[5:].isdigit():
                matching_branch = "-"
                for b in branches:
                    if tid.lower() in b.lower():
                        matching_branch = b
                        break
                workspace = wt_map.get(matching_branch, "main")
                tasks.append({
                    "id": tid,
                    "desc": desc,
                    "agent": agent,
                    "status": status,
                    "branch": matching_branch,
                    "workspace": workspace
                })

in_progress = [t for t in tasks if t["status"] in ("IN_PROGRESS", "AWAITING_HUMAN_APPROVAL", "IN_REVIEW_QA")]

if is_list_only:
    print("ID\tAGENTE\tESTADO\tRAMA\tWORKSPACE")
    for t in tasks:
        if t["status"] in ("IN_PROGRESS", "AWAITING_HUMAN_APPROVAL", "IN_REVIEW_QA", "TODO"):
            print("%s\t%s\t%s\t%s\t%s" % (t["id"], t["agent"], t["status"], t["branch"], t["workspace"]))
else:
    print("- Agentes activos concurrentes: %d" % len(in_progress))
    b_count = len([t for t in tasks if t["branch"] != "-"])
    print("- Ramas de tareas detectadas: %d" % b_count)
    print("- Workspaces aislados (worktrees): %d\n" % len(wt_map))
    if in_progress:
        print("| Tarea    | Agente                 | Estado      | Rama Git                         | Workspace |")
        print("| :---     | :---                   | :---        | :---                             | :---      |")
        for t in in_progress:
            print("| %-8s | %-22s | %-11s | %-32s | %s |" % (t["id"], t["agent"], t["status"], t["branch"], t["workspace"]))
    else:
        print("ℹ️  No hay agentes trabajando concurrentemente en este momento.")
' "$STATE_FILE" "$sub"
      ;;

    spawn)
      require_state
      local tid="${2:-}"
      [ -n "$tid" ] || die "Falta el ID de tarea."$'\n'"   Uso: ./task.sh swarm spawn TASK-XXX [--workspace branch|share]"
      tid=$(normalize_id "$tid")
      require_task "$tid"

      local cur_status
      cur_status=$(task_field "$tid" 5)
      if [ "$cur_status" = "TODO" ] || [ "$cur_status" = "BACKLOG" ]; then
        set_task "$tid" "IN_PROGRESS"
      fi

      local desc prefix slug branch ws_dir
      desc=$(task_field "$tid" 3)
      prefix="feature"
      case "$(printf '%s' "$desc" | tr '[:upper:]' '[:lower:]')" in
        bug[:\ ]*|fix[:\ ]*|hotfix[:\ ]*) prefix="fix";      desc="${desc#*[: ]}" ;;
        refactor[:\ ]*)                   prefix="refactor"; desc="${desc#*[: ]}" ;;
      esac
      slug=$(printf '%s\n' "$desc" | norm_text \
        | tr -cs 'a-z0-9' '-' | sed 's/^-//;s/-$//' | cut -c 1-30 | sed 's/-$//')
      branch="$prefix/$tid-${slug:-tarea}"

      ws_dir="$PROJECT_ROOT/.agents/workspaces/$tid"
      if [ -d "$ws_dir" ]; then
        say "ℹ️  El workspace aislado ya existe en: $ws_dir"
      else
        mkdir -p "$PROJECT_ROOT/.agents/workspaces"
        if in_git; then
          if git -C "$PROJECT_ROOT" show-ref --verify --quiet "refs/heads/$branch"; then
            if [ "$(git -C "$PROJECT_ROOT" branch --show-current 2>/dev/null)" = "$branch" ]; then
              git -C "$PROJECT_ROOT" worktree add --detach "$ws_dir" "$branch" >/dev/null 2>&1 \
                || git -C "$PROJECT_ROOT" worktree add "$ws_dir" "$branch" >/dev/null 2>&1
            else
              git -C "$PROJECT_ROOT" worktree add "$ws_dir" "$branch" >/dev/null 2>&1
            fi
          else
            git -C "$PROJECT_ROOT" worktree add -b "$branch" "$ws_dir" HEAD >/dev/null 2>&1 \
              || git -C "$PROJECT_ROOT" worktree add "$ws_dir" -B "$branch" HEAD >/dev/null 2>&1
          fi
        else
          mkdir -p "$ws_dir"
        fi
        say "🐝 Enjambre: Workspace aislado creado para $tid"
        say "   Directorio: $ws_dir"
        say "   Rama activa: $branch"
      fi
      ;;

    clean)
      require_state
      local tid="${2:-}"
      if [ -n "$tid" ]; then
        tid=$(normalize_id "$tid")
        local ws_dir="$PROJECT_ROOT/.agents/workspaces/$tid"
        if [ -d "$ws_dir" ]; then
          git worktree remove "$ws_dir" --force 2>/dev/null || rm -rf "$ws_dir"
          git worktree prune 2>/dev/null || true
          say "🧹 Workspace de $tid limpiado exitosamente."
        else
          say "ℹ️  No existe workspace para $tid."
        fi
      else
        if [ -d "$PROJECT_ROOT/.agents/workspaces" ]; then
          local wdir
          for wdir in "$PROJECT_ROOT/.agents/workspaces"/*; do
            if [ -d "$wdir" ]; then
              git worktree remove "$wdir" --force 2>/dev/null || rm -rf "$wdir"
            fi
          done
          rm -rf "$PROJECT_ROOT/.agents/workspaces"
          git worktree prune 2>/dev/null || true
          say "🧹 Todos los workspaces del enjambre han sido limpiados."
        else
          say "ℹ️  No hay workspaces activos para limpiar."
        fi
      fi
      ;;

    merge)
      require_state
      local tid="${2:-}"
      [ -n "$tid" ] || die "Falta el ID de tarea."$'\n'"   Uso: ./task.sh swarm merge TASK-XXX"
      tid=$(normalize_id "$tid")
      require_task "$tid"

      local cur_status
      cur_status=$(task_field "$tid" 5)
      if [ "$cur_status" != "DONE" ]; then
        die "La tarea $tid está en estado '$cur_status'. Solo las tareas aprobadas por QA en 'DONE' pueden fusionarse con swarm merge."
      fi

      if ! in_git; then
        die "swarm merge requiere un repositorio git."
      fi

      local branch
      branch=$(git branch --format="%(refname:short)" | grep -i "$tid" | head -1 || true)
      [ -n "$branch" ] || die "No se encontró una rama git local asociada a $tid."

      if [ -f "$PROJECT_ROOT/contracts.json" ]; then
        say "-> Validando contratos de integración previos a la fusión..."
        "$0" contracts validate "$PROJECT_ROOT/contracts.json" >/dev/null 2>&1 \
          || die "❌ Error de validación en contracts.json. Resuelve las discrepancias antes de fusionar."
      fi

      local ws_dir="$PROJECT_ROOT/.agents/workspaces/$tid"
      if [ -d "$ws_dir" ]; then
        git worktree remove "$ws_dir" --force 2>/dev/null || rm -rf "$ws_dir"
        git worktree prune 2>/dev/null || true
      fi

      local target_main="main"
      if ! git show-ref --verify --quiet "refs/heads/main"; then
        if git show-ref --verify --quiet "refs/heads/master"; then
          target_main="master"
        fi
      fi

      local curr_b
      curr_b=$(git branch --show-current 2>/dev/null || true)
      if [ "$curr_b" != "$target_main" ]; then
        git checkout "$target_main" >/dev/null 2>&1 \
          || die "No se pudo cambiar a $target_main para la fusión (¿cambios locales sin guardar?)."
      fi

      say "-> Fusionando $branch a $target_main con trazabilidad (--no-ff)..."
      git merge --no-ff "$branch" -m "chore($tid): fusionar tarea completada a $target_main" >/dev/null 2>&1 \
        || die "Conflicto o error al fusionar $branch en $target_main. Resuelve el conflicto manualmente."

      git branch -d "$branch" >/dev/null 2>&1 || git branch -D "$branch" >/dev/null 2>&1 || true

      say "🐝 Enjambre: Tarea $tid fusionada e integrada exitosamente a $target_main."
      say "   Rama eliminada: $branch"
      ;;

    run)
      require_state
      shift
      local parallel=3
      local exec_cmd=""
      local target_tasks=""
      while [ $# -gt 0 ]; do
        case "$1" in
          --parallel|-p)
            shift
            [ -n "${1:-}" ] || die "Falta el valor para --parallel."
            parallel="$1"
            ;;
          --parallel=*)
            parallel="${1#*=}"
            ;;
          --exec|-e)
            shift
            [ -n "${1:-}" ] || die "Falta el comando para --exec."
            exec_cmd="$1"
            ;;
          --exec=*)
            exec_cmd="${1#*=}"
            ;;
          -h|--help)
            say "Uso: ./task.sh swarm run [TASK-ID...] [--parallel N] [--exec 'cmd']"
            say "Despacha y orquesta concurrentemente workspaces aislados en git worktrees para las tareas indicadas."
            exit 0
            ;;
          TASK-*|task-*)
            target_tasks="$target_tasks $(normalize_id "$1")"
            ;;
          *)
            die "Argumento no reconocido para swarm run: '$1'"$'\n'"   Uso: ./task.sh swarm run [TASK-ID...] [--parallel N] [--exec 'cmd']"
            ;;
        esac
        shift
      done

      if [ -z "$target_tasks" ]; then
        target_tasks=$(awk -F'|' '
          /^\|[[:space:]]*`TASK-[0-9]+/ {
            id = $2;
            gsub(/[[:space:]]|`/, "", id);
            status = $5;
            gsub(/[[:space:]]/, "", status);
            if (status == "TODO" || status == "IN_PROGRESS") {
              print id;
            }
          }
        ' "$STATE_FILE" | tr '\n' ' ')
      fi

      target_tasks=$(printf '%s' "$target_tasks" | tr '\t\n' ' ' | sed 's/^[[:space:]]*//;s/[[:space:]]*$//')
      if [ -z "$target_tasks" ]; then
        say "ℹ️  No hay tareas en TODO o IN_PROGRESS para despachar en el enjambre."
        exit 0
      fi

      local task_count
      task_count=$(printf '%s\n' $target_tasks | wc -w | tr -d '[:space:]')
      say "${BLUE}${BOLD}=== Despachador de Enjambre Paralelo (Parallel Swarm Runner) ===${NC}"
      say "-> Tareas seleccionadas: $task_count"
      say "-> Concurrencia máxima: $parallel"

      local spawned_count=0
      local tid agent ws_dir
      for tid in $target_tasks; do
        tid=$(normalize_id "$tid")
        require_task "$tid"
        agent=$(task_field "$tid" 4)
        say "-> Despachando workspace para $tid (agente: $agent)..."
        "$0" swarm spawn "$tid" >/dev/null 2>&1 || true
        ws_dir="$PROJECT_ROOT/.agents/workspaces/$tid"
        if [ -d "$ws_dir" ]; then
          spawned_count=$((spawned_count + 1))
          say "   [OK] Workspace listo: $ws_dir"
        else
          say "   [WARN] No se pudo crear workspace para $tid"
        fi
      done

      if [ -n "$exec_cmd" ]; then
        say "-> Ejecutando en paralelo con concurrencia $parallel: '$exec_cmd'..."
        for tid in $target_tasks; do
          ws_dir="$PROJECT_ROOT/.agents/workspaces/$tid"
          if [ -d "$ws_dir" ]; then
            while [ "$(jobs -rp | wc -l)" -ge "$parallel" ]; do
              sleep 0.1
            done
            (
              cd "$ws_dir" && eval "$exec_cmd"
            ) &
          fi
        done
        wait
        say "✅ Ejecución paralela finalizada en todos los workspaces del enjambre."
      fi

      say "================================================================="
      say "${GREEN}${BOLD}✅ Enjambre despachado: $spawned_count/$task_count workspaces activos y listos para ejecución simultánea.${NC}"
      say "💡 Para ver el estado del enjambre: ./task.sh swarm status"
      say "💡 Para limpiar workspaces al terminar: ./task.sh swarm clean"
      ;;

    *)
      die "Comando swarm desconocido: '$sub'"$'\n'"   Uso: ./task.sh swarm [status|list|spawn TASK-XXX|run [TASK-XXX...] [--parallel N]|merge TASK-XXX|clean [TASK-XXX]]"
      ;;
  esac
}
