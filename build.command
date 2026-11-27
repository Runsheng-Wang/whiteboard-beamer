#!/bin/sh
# Local compilation only. No Codex, models, API keys, or network calls.
set -eu
cd -- "$(dirname -- "$0")"
if ! command -v xelatex >/dev/null 2>&1; then
  printf '%s\n' 'XeLaTeX not found. Install a TeX distribution first.' >&2
  exit 127
fi
mkdir -p build
for pass in 1 2; do
  xelatex -no-shell-escape -halt-on-error -file-line-error \
    -interaction=nonstopmode -output-directory=build main.tex
done
cp build/main.pdf main.pdf
printf '%s\n' 'PDF ready in this folder: main.pdf'
