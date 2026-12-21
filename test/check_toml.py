#!/usr/bin/env python3
"""Validate all TOML files under the Helix repository using stdlib tomllib."""

from __future__ import annotations

import sys
import tomllib
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SKIP_PARTS = {".git", ".venv", ".cache", "node_modules"}


def main(argv: list[str] | None = None) -> int:
    target = Path(argv[0]).resolve() if argv else ROOT
    files = sorted(
        path
        for path in target.rglob("*.toml")
        if not SKIP_PARTS.intersection(path.relative_to(target).parts)
    )
    errors = 0
    for path in files:
        try:
            with path.open("rb") as fh:
                tomllib.load(fh)
        except Exception as exc:
            print(f"TOML inválido em {path}: {exc}", file=sys.stderr)
            errors += 1
    if errors:
        return 1
    print(f"OK: {len(files)} arquivo(s) TOML validado(s) em {target}.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
