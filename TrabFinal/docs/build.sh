#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

pdflatex -interaction=nonstopmode -halt-on-error -file-line-error reportFinal.tex >/dev/null
pdflatex -interaction=nonstopmode -halt-on-error -file-line-error reportFinal.tex >/dev/null

marp slidesFinal.md \
  --pdf \
  --allow-local-files \
  --html \
  -o slidesFinal.pdf
