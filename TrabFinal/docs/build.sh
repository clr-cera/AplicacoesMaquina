#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

pandoc reportFinal.tex \
  -o reportFinal.pdf \
  --pdf-engine=pdflatex \
  --include-in-header=report_header.tex \
  -V geometry:margin=2.5cm \
  -V papersize=a4 \
  --resource-path=.:../outputs/figures

marp slidesFinal.md \
  --pdf \
  --allow-local-files \
  --html \
  -o slidesFinal.pdf
