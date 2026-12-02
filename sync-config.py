#!/usr/bin/env python3
# ----------------------------------------------------------------
# Utility: Helix Raw TTY Config Generator
# ----------------------------------------------------------------

import os
import sys


def render_tty_config(base_text: str) -> str:
    replacements = [
        (
            "# Recipe: Helix Editor Configuration",
            "# Recipe: Helix Editor Configuration (Raw TTY 16-Color Fallback)",
        ),
        (
            "### TEMA & VISUAL",
            "### TEMA & VISUAL (16 CORES CONSOLE)",
        ),
        (
            'theme = "dark_plus"',
            'theme = "term16_dark"',
        ),
        (
            "cursorcolumn = true",
            "cursorcolumn = false",
        ),
        (
            "cursorline = true",
            "cursorline = false",
        ),
        (
            "mouse = true",
            "mouse = false\ntrue-color = false",
        ),
        (
            'insert = "bar"',
            'insert = "block"',
        ),
        (
            'select = "underline"',
            'select = "block"',
        ),
    ]
    out = base_text
    for src, dst in replacements:
        if src not in out:
            raise ValueError(f"Expected pattern missing from config.toml: {src}")
        out = out.replace(src, dst, 1)
    return out


def main() -> int:
    check_only = "--check" in sys.argv[1:]
    root = os.path.dirname(os.path.abspath(__file__))
    src_path = os.path.join(root, "config.toml")
    dst_path = os.path.join(root, "config-tty.toml")

    with open(src_path, "r", encoding="utf-8") as fh:
        base_text = fh.read()

    rendered = render_tty_config(base_text)
    current = ""
    if os.path.exists(dst_path):
        with open(dst_path, "r", encoding="utf-8") as fh:
            current = fh.read()

    if current != rendered:
        if check_only:
            print(f"DRIFT: {dst_path}", file=sys.stderr)
            return 1
        with open(dst_path, "w", encoding="utf-8", newline="\n") as fh:
            fh.write(rendered)
        os.chmod(dst_path, 0o644)
    return 0


if __name__ == "__main__":
    sys.exit(main())
