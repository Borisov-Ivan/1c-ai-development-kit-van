# Debug

## Verify decision ledger

```yaml
closed_decisions: []
decision_round: 0
open_decision_id: null
refuted_premises: []
```

## Extend — 2026-12-26

- Источник: repair-from-verify; `--from-verify reports/verification-2026-12-26.md`; `reports/design-challenge-2026-12-26.md`
- Architect Gate: не требовался
- Следующий шаг: сверка закрытия пунктов G1 и G2, затем итоговый отчёт проверки

### Что изменено

- `design.md`: Existing Mechanisms, строка архивации заявки; Behavior Contract, строка 4; Decisions 2 и 3
- `tasks.md`: S2.3, S2.4

Изменившиеся узлы:

- `design.md` — Existing Mechanisms, строка «Архивация заявки»
- `design.md` — Behavior Contract, строка 4
- `design.md` — Decisions 2 и 3
- `tasks.md` — срез S2: S2.3, S2.4

### Disposition

| Тема | Источник | Disposition |
|---|---|---|
| G1 | design-challenge | accepted |
| G2 | design-challenge | accepted |

### Темы

G1, G2

## Slice Gate Decisions

### Slice S1 — Карточка конца серии и перенос после согласия (2026-12-26)
Срез: S1 — Карточка конца серии и перенос после согласия
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-26.md

### Slice S1 — Карточка конца серии и перенос после согласия (2026-12-26)
Срез: S1 — Карточка конца серии и перенос после согласия
Решение: отложено до финального теста
Обоснование: ответ 3; приёмка не отмечена.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-26.md

### Slice S2 — Просмотр законченной серии и поздняя архивация (2026-12-26)
Срез: S2 — Просмотр законченной серии и поздняя архивация
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary. Это финальный тест: рабочие задачи обоих срезов закрыты, приёмки S1 и S2 открыты.
Изменения tasks: нет (S1.accept и S2.accept остаются [ ])
Связанный отчёт: reports/handoff-acceptance-S2-2026-12-26.md

### Slice S1 — Карточка конца серии и перенос после согласия (2026-12-26)
Срез: S1 — Карточка конца серии и перенос после согласия
Решение: принят
Обоснование: ответ 1 на финальном тесте; основной тест был на карточке.
Изменения tasks: S1.accept отмечена [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-26.md

### Slice S2 — Просмотр законченной серии и поздняя архивация (2026-12-26)
Срез: S2 — Просмотр законченной серии и поздняя архивация
Решение: принят
Обоснование: ответ 1 на финальном тесте.
Изменения tasks: S2.accept отмечена [x]
Связанный отчёт: reports/slice-acceptance-S2-2026-12-26.md

## Extend — 2026-12-26

- Источник: repair-from-verify; `--from-verify reports/verification-2026-12-26-3.md`; `reports/design-challenge-2026-12-26-2.md`
- Architect Gate: не требовался
- Следующий шаг: сверка закрытия пунктов G3 и G4, затем взгляд на изменённые узлы

### Что изменено

- `proposal.md`: What Changes п.4
- `design.md`: Context; Existing Mechanisms, строка «Каталог живых серий»; Design Rationale; Behavior Contract, строки 4 и 9; Decisions 3 и 4
- `specs/change-series-roadmap/spec.md`: требования «Поздняя архивация убирает законченную серию» и «Имя новой серии не совпадает с уже убранной»
- `tasks.md`: S2.3, S2.6

Изменившиеся узлы:

- `design.md` — Context
- `design.md` — Existing Mechanisms, строка «Каталог живых серий»
- `design.md` — Design Rationale
- `design.md` — Behavior Contract, строки 4 и 9
- `design.md` — Decisions 3 и 4
- `design.md` — Blast Radius, строка «Место архива серий»
- `specs/change-series-roadmap/spec.md` — требование «Поздняя архивация убирает законченную серию»
- `specs/change-series-roadmap/spec.md` — требование «Имя новой серии не совпадает с уже убранной»
- `tasks.md` — срез S2: S2.3, S2.6
- `proposal.md` — What Changes п.4

### Disposition

| Тема | Источник | Disposition |
|---|---|---|
| G3 | design-challenge | accepted |
| G4 | design-challenge | accepted |

### Темы

G3, G4

## Path correction — 2026-12-26
Решение: место архива серий — `openspec/roadmaps/archive/YYYY-MM-DD-<серия>/`, как у архива заявок.
Обоснование: указание после пробного переноса серии `kit-coherence`.
Изменения: навыки закрытия, просмотра, разбора, создания, проверки и пакета; словарь; ADR-0033; proposal, design, delta spec и tasks этой заявки. Подписи S1.accept и S2.accept остаются [x]. Главная спека не правилась.
Папка серии: `openspec/roadmaps/archive/2026-12-26-kit-coherence/`.

