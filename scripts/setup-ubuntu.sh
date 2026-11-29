#!/usr/bin/env bash
set -euo pipefail
if ! command -v apt-get >/dev/null; then
  echo 'Этот скрипт предназначен для Ubuntu/Debian.' >&2
  exit 1
fi
sudo apt-get update
sudo apt-get install -y texlive-latex-extra texlive-lang-cyrillic texlive-fonts-recommended cm-super latexmk
if command -v code >/dev/null; then
  code --install-extension James-Yu.latex-workshop
else
  echo 'VS Code не найден. Установите его, затем расширение James-Yu.latex-workshop.'
fi
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
bash scripts/build.sh
