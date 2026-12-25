# Лекции

Общий репозиторий лекций. Каждый предмет находится в собственной папке.

| Предмет | Готовый PDF | Исходники | Замечания к материалу |
| --- | --- | --- | --- |
| Комплексный анализ | [Читать PDF](complex-analysis/lectures.pdf) | [Открыть](complex-analysis/) | [Замечания](complex-analysis/complex_analysis_notes.md) |
| Механика сплошных сред | [Презентации лекций 1–15](continuum-mechanics/lectures.pdf) | [Конспект LaTeX](continuum-mechanics/) | [Замечания к конспекту](continuum-mechanics/mss_notes.md) |
| Функциональный анализ | [Читать PDF](functional-analysis/lectures.pdf) | [Открыть](functional-analysis/) | [Замечания](functional-analysis/functional_analysis_notes.md) |
| Функциональный анализ_2 | [Читать PDF](functional-analysis-2/lectures.pdf) | [Открыть](functional-analysis-2/) | [Замечания](functional-analysis-2/functional_analysis_notes.md) |

## Структура

```text
Лекции/
├── AGENTS.md
├── CONTRIBUTING.md
├── scripts/
├── complex-analysis/
│   ├── main.tex
│   ├── preamble.tex
│   ├── latexmkrc
│   ├── lectures/
│   ├── images/
│   └── lectures.pdf
├── functional-analysis/
│   ├── main.tex
│   ├── preamble.tex
│   ├── latexmkrc
│   ├── lectures/
│   └── lectures.pdf
├── functional-analysis-2/
│   ├── main.tex
│   ├── preamble.tex
│   ├── latexmkrc
│   ├── lectures/
│   ├── images/
│   └── lectures.pdf
└── continuum-mechanics/
    ├── main.tex
    ├── preamble.tex
    ├── latexmkrc
    ├── lectures/
    ├── images/
    └── lectures.pdf
```

## Ubuntu: установка и сборка

```bash
bash scripts/setup-ubuntu.sh
```

Установка TeX Live требует sudo. Затем можно собрать конспекты:

```bash
bash scripts/build.sh
```

Или одного предмета:

```bash
bash scripts/build.sh complex-analysis
bash scripts/build.sh functional-analysis
bash scripts/build.sh functional-analysis-2
```

Результат сборки — `build/main.pdf`, его копия для публикации —
`lectures.pdf` в папке этого предмета. LaTeX Workshop в VS Code собирает
`build/main.pdf`; для обновления публикуемой копии используйте скрипт выше.

PDF по МСС содержит объединённые презентации. Команда
`bash scripts/build.sh continuum-mechanics` собирает прежний конспект
в `continuum-mechanics/build/main.pdf`.

В репозиторий включены исходники, необходимые рисунки, настройки и конечные
PDF. Оригинальные сканы и фотографии в `sources/`, промежуточные слайды,
ZIP-архивы и временные файлы сборки сохранены локально и исключены из Git.
Они не требуются для компиляции. Оговорки к исходному материалу находятся
в файлах замечаний по каждому предмету.

## Совместная работа

Порядок внесения изменений описан в [CONTRIBUTING.md](CONTRIBUTING.md).
Публичный репозиторий доступен для чтения всем. Приглашённые collaborators
могут отправлять ветки; остальные участники предлагают изменения через fork
и Pull Request. Приглашения: Settings → Collaborators → Add people.

## Автоматическая сборка

GitHub Actions собирает конспекты при push и в Pull Request. Результаты
можно скачать в разделе Actions. После изменений в main успешно собранные
`lectures.pdf` автоматически сохраняются в репозиторий отдельным коммитом.
Если сборка не удалась, опубликованные PDF не заменяются.

Новый предмет добавляется как папка верхнего уровня со своими `main.tex`,
`preamble.tex`, `latexmkrc`, лекциями и рисунками. Общий скрипт найдёт его
автоматически; добавьте ссылку на предмет в таблицу выше.
