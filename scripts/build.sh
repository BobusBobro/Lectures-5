#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
if ! command -v latexmk >/dev/null || ! command -v pdflatex >/dev/null; then
  echo 'Не найдены latexmk или pdflatex. Выполните: bash scripts/setup-ubuntu.sh' >&2
  exit 127
fi
if (( $# )); then
  subjects=("$@")
else
  subjects=()
  for main in */main.tex; do
    [[ "$main" == continuum-mechanics/main.tex ]] && continue
    [[ -f "$main" ]] && subjects+=("${main%/main.tex}")
  done
fi
if (( ${#subjects[@]} == 0 )); then
  echo 'Не найдены папки предметов с main.tex.' >&2
  exit 1
fi
for subject in "${subjects[@]}"; do
  if [[ "$subject" == */* || ! -f "$subject/main.tex" ]]; then
    echo "Неизвестный предмет: $subject" >&2
    exit 1
  fi
  (
    cd -- "$subject"
    latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
    if [[ "$subject" == continuum-mechanics ]]; then
      # Презентации МСС публикуются в mss-1.pdf и mss-2.pdf.
      printf '\nГотовый PDF конспекта LaTeX: %s/build/main.pdf\n' "$PWD"
    else
      cp -- build/main.pdf lectures.pdf
      printf '\nГотовый PDF: %s/lectures.pdf\n' "$PWD"
    fi
  )
done
