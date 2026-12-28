#!/usr/bin/env python3
"""Genera tipos TypeScript y mapa tipado de endpoints desde contracts.json.

Uso:
  python3 .agents/scripts/contracts-types.py [--file contracts.json] [--output src/api/types.ts]
"""
import argparse
import json
import pathlib
import re
import sys


def pascal(name: str) -> str:
    parts = re.split(r"[^a-zA-Z0-9]+", name)
    return "".join(p[:1].upper() + p[1:] for p in parts if p) or "Endpoint"


def json_type_to_ts(val) -> str:
    if isinstance(val, str):
        low = val.lower().strip()
        if low in ("string", "uuid", "date", "datetime", "email"):
            return "string"
        if low in ("number", "integer", "int", "float"):
            return "number"
        if low in ("boolean", "bool"):
            return "boolean"
        if low.endswith("[]"):
            return f"{json_type_to_ts(low[:-2])}[]"
        if low in ("any", "unknown", "object", "null"):
            return low
        return "unknown"
    if isinstance(val, bool):
        return "boolean"
    if isinstance(val, (int, float)):
        return "number"
    if isinstance(val, list):
        return f"Array<{json_type_to_ts(val[0])}>" if val else "unknown[]"
    if isinstance(val, dict):
        if "type" in val and len(val) <= 3 and isinstance(val["type"], str):
            t = val["type"].lower()
            if t == "object" and isinstance(val.get("properties"), dict):
                return json_type_to_ts(val["properties"])
            return json_type_to_ts(t)
        fields = []
        for k, v in val.items():
            opt = "?" if k.endswith("?") else ""
            clean_k = k.rstrip("?")
            key_repr = clean_k if re.match(r"^[A-Za-z_][A-Za-z0-9_]*$", clean_k) else json.dumps(clean_k)
            fields.append(f"{key_repr}{opt}: {json_type_to_ts(v)}")
        return "{ " + "; ".join(fields) + " }" if fields else "Record<string, unknown>"
    return "unknown"


def generate(data: dict) -> str:
    lines = [
        "/* eslint-disable */",
        "// Archivo generado automaticamente por `task.sh contracts types` desde contracts.json.",
        f"// Version del contrato: {data.get('version', 'unknown')}",
        "",
    ]
    endpoints = data.get("endpoints", [])
    endpoint_entries = []

    for idx, ep in enumerate(endpoints):
        method = str(ep.get("method", "GET")).upper()
        path = str(ep.get("path", "/"))
        eid = str(ep.get("id") or f"{method}_{path}_{idx}")
        base = pascal(eid)

        req = ep.get("request") or {}
        req_body = req.get("body") if isinstance(req, dict) else None
        req_ts = json_type_to_ts(req_body) if req_body is not None else "undefined"

        responses = ep.get("responses") or {}
        res_2xx = None
        if isinstance(responses, dict):
            for code in ("200", "201", "202", "204"):
                if code in responses:
                    res_2xx = responses[code]
                    break
        res_body = res_2xx.get("body", res_2xx) if isinstance(res_2xx, dict) else res_2xx
        res_ts = json_type_to_ts(res_body) if res_body is not None else "unknown"

        lines.append(f"export type {base}Request = {req_ts};")
        lines.append(f"export type {base}Response = {res_ts};")
        lines.append("")
        endpoint_entries.append(
            f"  {json.dumps(eid)}: {{ method: {json.dumps(method)}; path: {json.dumps(path)}; auth: {'true' if ep.get('auth') else 'false'}; request: {base}Request; response: {base}Response }};"
        )

    lines.append("export interface ApiContracts {")
    lines.extend(endpoint_entries)
    lines.append("}")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    ap = argparse.ArgumentParser(description="Genera tipos TypeScript desde contracts.json")
    ap.add_argument("--file", default="contracts.json", help="Ruta al archivo contracts.json")
    ap.add_argument("--output", default="", help="Ruta de salida .ts (stdout si se omite)")
    args = ap.parse_args()

    src = pathlib.Path(args.file)
    if not src.is_file():
        print(f"❌ Archivo de contratos no encontrado: {src}", file=sys.stderr)
        return 1
    try:
        data = json.loads(src.read_text(encoding="utf-8"))
    except Exception as exc:
        print(f"❌ Error al leer JSON en {src}: {exc}", file=sys.stderr)
        return 1

    ts = generate(data)
    if args.output:
        out = pathlib.Path(args.output)
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(ts, encoding="utf-8")
        print(f"✅ Tipos TypeScript generados en {out} ({len(data.get('endpoints', []))} endpoints)")
    else:
        sys.stdout.write(ts)
    return 0


if __name__ == "__main__":
    sys.exit(main())
