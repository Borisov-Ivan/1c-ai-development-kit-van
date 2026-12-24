# Debug

## Verify decision ledger

### 2026-12-24 — пакет просьбы включить модель

- id: ask-while-fallback
  choice: 1A
  premise: none
  result: если основной модели нет, а запас есть, просьба включить основную печатается сразу, а вызов идёт на запас.
  confirmed_by: user
  confirmed_at: 2026-12-24

- id: do-not-wait
  choice: 2A
  premise: none
  result: после просьбы ответ не ожидается, вызов продолжается сразу.
  confirmed_by: user
  confirmed_at: 2026-12-24

- id: ask-once
  choice: 3A
  premise: none
  result: одна недостающая модель просится один раз за чат, дальше остаётся короткая строка предупреждения.
  confirmed_by: user
  confirmed_at: 2026-12-24

## Extend — 2026-12-24

- Источник: internal repair-from-verify по `reports/design-challenge-2026-12-24.md`
- Что изменено: дописаны место списка этой сессии, строка «Ревью кода» и порядок «основной нет — запас есть», текст просьбы и её место в чате, удаление иллюстрации версии, причина выбора 3.1 Pro, строка Blast Radius про пример вызова. Выбранный путь и закрытые решения ask-while-fallback, do-not-wait, ask-once не менялись.
- Disposition: G1 accepted; G2 accepted; G3 accepted; G4 accepted; G5 accepted; G6 accepted; G7 accepted
- Темы: G1, G2, G3, G4, G5, G6, G7
- Architect Gate: не требовался
- Узлы: `proposal.md` Why; `design.md` Decisions, Behavior Contract, Blast Radius, Slices, карта правок; `specs/subagent-model-mapping/spec.md` четыре изменённых требования; `tasks.md` S1.2, S1.4, S1.5, S1.6, S1.8, S1.9, S1.10, S1.accept
- Следующий шаг: повторная проверка постановки
- repair_attempt: 1

## Slice Gate Decisions

### Slice S1 — Живой список, 3.1 Pro и просьба включить модель (2026-12-24)
Срез: S1 — Живой список, 3.1 Pro и просьба включить модель
Решение: awaiting-acceptance
Обоснование: все рабочие задачи реализованы; приёмочная задача передана на ручной прогон Primary.
Изменения tasks: нет (S1.accept остаётся [ ])
Связанный отчёт: reports/handoff-acceptance-S1-2026-12-24.md

### Slice S1 — Живой список, 3.1 Pro и просьба включить модель (2026-12-24)
Срез: S1 — Живой список, 3.1 Pro и просьба включить модель
Решение: принят
Обоснование: ответ 1 на финальном тесте, без замечаний
Изменения tasks: S1.accept = [x]
Связанный отчёт: reports/slice-acceptance-S1-2026-12-24.md
