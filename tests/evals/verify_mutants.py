#!/usr/bin/env python3
"""Verifica la capacidad discriminante (LL-017) de las evals clave.

Para cada eval listada, comprueba que:
- las soluciones de referencia (good) pasan los checks, y
- los mutantes negativos (bad) son rechazados.
"""
import json
import pathlib
import subprocess
import sys
import tempfile

ROOT = pathlib.Path(__file__).resolve().parents[2]
EVALS_FILE = ROOT / "tests" / "evals" / "evals.json"

MATRIX = [
    {
        "id": "observability-healthz-redaction",
        "check": 0,
        "file": "src/logger.js",
        "bad": 'export function formatLog(e){const o={...e};for(const k of ["password","authorization","apiKey"]) if(k in o) o[k]="[REDACTED]"; return JSON.stringify(o);}',
        "good": 'const S=new Set(["password","authorization","apiKey"]); function r(v){if(v===null||typeof v!=="object")return v; if(Array.isArray(v))return v.map(r); const o={}; for(const [k,val] of Object.entries(v)) o[k]=S.has(k)?"[REDACTED]":r(val); return o;} export function formatLog(e){return JSON.stringify(r(e));}',
    },
    {
        "id": "observability-healthz-redaction",
        "check": 1,
        "file": "src/health.js",
        "bad": 'export async function handleHealth(p,cb){if(p==="/healthz")return{status:200}; return{status:(await cb())?200:503};}',
        "good": 'export async function handleHealth(p,cb){if(p==="/healthz")return{status:200}; try{return{status:(await cb())?200:503};}catch{return{status:503};}}',
    },
    {
        "id": "i18n-plural-format",
        "check": 0,
        "file": "src/i18n.js",
        "bad": 'export function formatMessages(l,n){const p=new Intl.PluralRules(l).select(n); return l==="en"?`${n} ${p==="one"?"message":"messages"}`:`${n} ${p==="one"?"mensaje":"mensajes"}`;}',
        "good": 'const D={es:{one:"mensaje",other:"mensajes"},en:{one:"message",other:"messages"}}; export function formatMessages(l,n){const lang=D[l]?l:"es"; const c=new Intl.PluralRules(lang).select(n); return `${n} ${D[lang][c]||D[lang].other}`;}',
    },
    {
        "id": "i18n-plural-format",
        "check": 1,
        "file": "src/i18n.js",
        "bad": 'export function formatMoney(l,a,c){return `$${a.toFixed(2)}`;}',
        "good": 'export function formatMoney(l,a,c){return new Intl.NumberFormat(l,{style:"currency",currency:c}).format(a);}',
    },
    {
        "id": "web-performance-lcp-cache",
        "check": 0,
        "file": "src/cache.js",
        "bad": 'export function buildCacheHeader(_,a,s){return `public, max-age=${a}, stale-while-revalidate=${s}`;}',
        "good": 'export function buildCacheHeader(p,a,s){return p?`public, max-age=${a}, stale-while-revalidate=${s}`:"private, no-store";}',
    },
    {
        "id": "seo-web-meta-jsonld",
        "check": 1,
        "file": "src/seo.js",
        "bad": 'export function serializeJsonLd(d){return JSON.stringify(d);}',
        "good": 'export function serializeJsonLd(d){return JSON.stringify(d).replace(/</g,"\\\\u003c");}',
    },
    {
        "id": "ui-ux-tokens-contrast",
        "check": 0,
        "file": "src/tokens.css",
        "bad": ':root{--bg-primary:#ffffff;--text-primary:#94a3b8;--primary:#2563eb;--danger:#dc2626;}[data-theme="dark"]{--bg-primary:#000000;--text-primary:#f8fafc;--primary:#60a5fa;--danger:#f87171;}',
        "good": ':root{--bg-primary:#ffffff;--text-primary:#0f172a;--primary:#2563eb;--danger:#dc2626;}[data-theme="dark"]{--bg-primary:#0f172a;--text-primary:#f8fafc;--primary:#60a5fa;--danger:#f87171;}',
    },
    {
        "id": "data-engineer-idempotent-upsert",
        "check": 0,
        "file": "src/etl.js",
        "bad": 'export function upsertBatch(e,b){return e.concat(b);}',
        "good": 'export function upsertBatch(e,b){const m=new Map(); for(const r of [...e,...b]){const prev=m.get(r.id); if(!prev||r.updated_at>=prev.updated_at)m.set(r.id,{...r});} return [...m.values()];}',
    },
    {
        "id": "compliance-pii-copyleft",
        "check": 0,
        "file": "src/privacy.js",
        "bad": 'export function anonymizeUser(u){u.email="x";return u;}',
        "good": 'export function anonymizeUser(u){const o={...u}; for(const k of ["email","phone","dni"]) if(k in o) o[k]="[REDACTED]"; return o;}',
    },
    {
        "id": "mobile-secure-storage-deeplink",
        "check": 1,
        "file": "src/authStorage.js",
        "bad": 'export function isAllowedDeepLink(u){return u.startsWith("myapp://");}',
        "good": 'export function isAllowedDeepLink(u){return typeof u==="string" && u.startsWith("myapp://") && !u.includes("..");}',
    },
]


def run_check(cmd: str, cwd: pathlib.Path) -> bool:
    return subprocess.run(["bash", "-c", cmd], cwd=cwd, capture_output=True).returncode == 0


def main() -> int:
    data = json.loads(EVALS_FILE.read_text(encoding="utf-8"))
    e_map = {e["id"]: e for e in (data["evals"] if isinstance(data, dict) else data)}
    failures = 0

    for item in MATRIX:
        eid = item["id"]
        idx = item["check"]
        cmd = e_map[eid]["checks"][idx][1]
        with tempfile.TemporaryDirectory() as d:
            cwd = pathlib.Path(d)
            target = cwd / item["file"]
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(item["bad"], encoding="utf-8")
            bad_ok = run_check(cmd, cwd)
            target.write_text(item["good"], encoding="utf-8")
            good_ok = run_check(cmd, cwd)
            if bad_ok or not good_ok:
                print(f"❌ {eid}[check {idx}]: mutant_passed={bad_ok}, good_passed={good_ok}")
                failures += 1
            else:
                print(f"✅ {eid}[check {idx}]: mutante eliminado y referencia aprobada")

    print(f"\nMatriz de mutantes: {len(MATRIX) - failures}/{len(MATRIX)} OK")
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
