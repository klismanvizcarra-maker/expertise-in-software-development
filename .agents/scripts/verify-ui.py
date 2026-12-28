#!/usr/bin/env python3
"""Verificación rápida de smoke UI / HTML / a11y / cabeceras de seguridad (stdlib Python).

Uso:
  python3 .agents/scripts/verify-ui.py --url http://127.0.0.1:3000
  python3 .agents/scripts/verify-ui.py --file path/to/index.html
"""
from __future__ import annotations

import argparse
from html.parser import HTMLParser
import pathlib
import sys
import urllib.request


class HtmlAudit(HTMLParser):
    def __init__(self) -> None:
        super().__init__()
        self.has_lang = False
        self.has_title = False
        self.in_title = False
        self.title_text = ""
        self.imgs_missing_alt = 0
        self.has_viewport = False
        self.has_main = False

    def handle_starttag(self, tag: str, attrs: list) -> None:
        d = {k.lower(): (v or "") for k, v in attrs}
        t = tag.lower()
        if t == "html" and d.get("lang", "").strip():
            self.has_lang = True
        elif t == "title":
            self.has_title = True
            self.in_title = True
        elif t == "meta" and d.get("name", "").lower() == "viewport":
            self.has_viewport = True
        elif t == "img" and "alt" not in d:
            self.imgs_missing_alt += 1
        elif t == "main":
            self.has_main = True

    def handle_endtag(self, tag: str) -> None:
        if tag.lower() == "title":
            self.in_title = False

    def handle_data(self, data: str) -> None:
        if self.in_title:
            self.title_text += data


def audit_html(html: str, headers: dict | None = None) -> tuple[list[str], list[str]]:
    parser = HtmlAudit()
    parser.feed(html)
    errors: list[str] = []
    warnings: list[str] = []

    if not parser.has_lang:
        errors.append("Falta atributo lang en <html> (a11y WCAG).")
    if not (parser.has_title and parser.title_text.strip()):
        errors.append("Falta <title> no vacío.")
    if not parser.has_viewport:
        warnings.append("Falta <meta name=\"viewport\"> para responsive móvil.")
    if parser.imgs_missing_alt > 0:
        errors.append(f"{parser.imgs_missing_alt} imagen(es) <img> sin atributo alt.")
    if not parser.has_main:
        warnings.append("Recomendado envolver contenido principal en <main>.")

    if headers is not None:
        low = {k.lower(): v for k, v in headers.items()}
        if "x-content-type-options" not in low:
            warnings.append("Cabecera X-Content-Type-Options ausente.")
        if "content-security-policy" not in low and "x-frame-options" not in low:
            warnings.append("Faltan CSP frame-ancestors / X-Frame-Options.")
    return errors, warnings


def main() -> int:
    ap = argparse.ArgumentParser(description="Smoke check de HTML, a11y básica y cabeceras HTTP")
    ap.add_argument("--url", default="", help="URL HTTP/HTTPS a auditar")
    ap.add_argument("--file", default="", help="Archivo HTML local a auditar")
    args = ap.parse_args()

    if not args.url and not args.file:
        print("❌ Debes indicar --url o --file.", file=sys.stderr)
        return 1

    headers = None
    if args.file:
        p = pathlib.Path(args.file)
        if not p.is_file():
            print(f"❌ Archivo no encontrado: {p}", file=sys.stderr)
            return 1
        html = p.read_text(encoding="utf-8", errors="ignore")
        target = str(p)
    else:
        try:
            with urllib.request.urlopen(args.url, timeout=10) as resp:
                status = resp.getcode()
                headers = dict(resp.headers.items())
                html = resp.read().decode("utf-8", errors="ignore")
                if status >= 400:
                    print(f"❌ HTTP {status} en {args.url}")
                    return 1
        except Exception as exc:
            print(f"❌ No se pudo consultar {args.url}: {exc}", file=sys.stderr)
            return 1
        target = args.url

    errors, warnings = audit_html(html, headers)
    print(f"=== Verify UI: {target} ===")
    for w in warnings:
        print(f"  ⚠️  {w}")
    for e in errors:
        print(f"  ❌ {e}")
    if errors:
        print(f"\nResultado: {len(errors)} error(es), {len(warnings)} aviso(s).")
        return 1
    print(f"✅ Smoke UI aprobado ({len(warnings)} aviso(s)).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
