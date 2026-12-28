#!/usr/bin/env bash
# ==============================================================================
# Biblioteca de Contratos de Integración para task.sh (SKILL MAESTRO)
# Subcomandos: validate | mock | export openapi
# Compatible con bash 3.2 (macOS) y GNU bash (Linux).
# ==============================================================================

contracts_cmd() {
  local sub="${1:-validate}"
  case "$sub" in
    validate)
      local c_file="${2:-$PROJECT_ROOT/contracts.json}"
      [ -f "$c_file" ] || die "Archivo de contratos no encontrado: $c_file"$'\n'"   Uso: ./task.sh contracts validate [ruta/contracts.json]"
      python3 -c '
import json, sys

path = sys.argv[1]
try:
    with open(path, "r", encoding="utf-8") as f:
        data = json.load(f)
except Exception as e:
    sys.exit(f"❌ Error al leer o parsear JSON en {path}: {e}")

if not isinstance(data, dict):
    sys.exit(f"❌ El archivo de contratos debe ser un objeto JSON (dict), no {type(data).__name__}")

if "version" not in data:
    sys.exit("❌ Falta la clave obligatoria \"version\" en el contrato")

if "endpoints" not in data or not isinstance(data["endpoints"], list):
    sys.exit("❌ Falta la clave obligatoria \"endpoints\" o no es una lista")

valid_methods = {"GET", "POST", "PUT", "PATCH", "DELETE", "OPTIONS", "HEAD"}
for idx, ep in enumerate(data["endpoints"]):
    if not isinstance(ep, dict):
        sys.exit(f"❌ El endpoint en indice {idx} no es un objeto")
    method = ep.get("method")
    ep_path = ep.get("path")
    if not method or not isinstance(method, str) or method.upper() not in valid_methods:
        sys.exit(f"❌ Endpoint #{idx + 1} tiene metodo HTTP invalido: {method}")
    if not ep_path or not isinstance(ep_path, str) or not ep_path.startswith("/"):
        sys.exit(f"❌ Endpoint #{idx + 1} ({method}) tiene ruta invalida (debe empezar con /): {ep_path}")

count = len(data["endpoints"])
print(f"✅ Contratos válidos: {count} endpoints definidos en {path}")
' "$c_file" || exit 1
      ;;
    mock)
      shift
      local mock_script="$SCRIPT_DIR/contracts-mock.py"
      [ -f "$mock_script" ] || mock_script="$PROJECT_ROOT/.agents/scripts/contracts-mock.py"
      [ -f "$mock_script" ] || die "Script contracts-mock.py no encontrado."
      exec python3 "$mock_script" "$@"
      ;;
    export|openapi)
      shift
      if [ "${1:-}" = "openapi" ]; then
        shift
      fi
      local oapi_script="$SCRIPT_DIR/contracts-openapi.py"
      [ -f "$oapi_script" ] || oapi_script="$PROJECT_ROOT/.agents/scripts/contracts-openapi.py"
      [ -f "$oapi_script" ] || die "Script contracts-openapi.py no encontrado."
      exec python3 "$oapi_script" "$@"
      ;;
    types)
      shift
      local types_script="$SCRIPT_DIR/contracts-types.py"
      [ -f "$types_script" ] || types_script="$PROJECT_ROOT/.agents/scripts/contracts-types.py"
      [ -f "$types_script" ] || die "Script contracts-types.py no encontrado."
      exec python3 "$types_script" "$@"
      ;;
    *)
      die "Comando contracts desconocido: '$sub'"$'\n'"   Uso: ./task.sh contracts [validate [ruta]|mock [--port N] [--file ruta]|export openapi [--file ruta] [--output ruta]|types [--file ruta] [--output ruta]]"
      ;;
  esac
}
