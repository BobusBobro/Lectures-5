# Функциональный анализ

Лекции 1–10 в едином стиле репозитория.

- `main.tex` — главный файл и оглавление.
- `preamble.tex` — пакеты, обозначения и оформление утверждений.
- `lectures/lecture_01.tex` … `lecture_10.tex` — тексты лекций.
- `latexmkrc` — настройки сборки pdfLaTeX.
- `lectures.pdf` — собранный конспект.
- `functional_analysis_notes.md` — происхождение текста и замечания.

Из корня репозитория:

```bash
bash scripts/build.sh functional-analysis
```

Либо из этой папки: `latexmk -pdf main.tex`.
Результат — `build/main.pdf`. Все необходимые исходники включены;
исходные сканы и старые ZIP-архивы для компиляции не нужны.
