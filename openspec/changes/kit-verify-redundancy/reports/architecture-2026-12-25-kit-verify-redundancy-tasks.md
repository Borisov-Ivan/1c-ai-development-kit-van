---
report_type: architecture
generated_at: 2026-12-25
agent: onec-code-architect
mode: task-decomposition
scope:
  change: kit-verify-redundancy
  slices: [S1, S2]
  files:
    - openspec/changes/kit-verify-redundancy/tasks.md
    - .cursor/skills/openspec-verify-change/SKILL.md
    - .cursor/skills/openspec-verify-change/scripts/plan-snapshot.ps1
    - openspec/adrs/ADR-0045-auto-repair-rechecks-changed-nodes.md
  modules: []
  capabilities: [verify-stop-repeat, contract-staleness, value-efficient-verify, kit-protocol-coherence]
related_reports:
  - reports/architecture-2026-12-25-kit-verify-redundancy.md
  - reports/architecture-2026-12-25-kit-verify-redundancy-slices.md
confidence: high
open_questions_count: 0
superseded_by: null
---

# Декомпозиция задач — kit-verify-redundancy

## KB references

- Индекс `openspec/knowledge/_index.yaml` отсутствует: not relevant — фактов базы знаний для нарезки задач нет; индекс не создаётся. Discovery совпадений не дал.

## Результат

Полный `tasks.md` записан в `openspec/changes/kit-verify-redundancy/tasks.md`. Два среза из `design.md` `## Slices`. Код 1С не входит. Поставка не правилась: только список задач.

- **S1** «Проверка сама доводит план»: 26 рабочих задач + `S1.accept`. Primary — один итог, что работу можно начинать, без просьбы описать, как поступить.
- **S2** «Суммы считает один скрипт»: 11 рабочих задач + `S2.accept`. Primary — повтор при неизменном плане оставляет проверку в силе, новых программ подсчёта нет.
- Зависимости срезов: нет. Задачи S2 не ждут `S1.accept`. Общий файл навыка проверки правится разными абзацами.
- ADR-0045 пишется в S1 вместе с циклом проверки; дополняет ADR-0044; пять инвариантов ADR-0020 не отменяет.
- Скрипт `plan-snapshot.ps1` создаётся в S2; до вызова из навыков это не отдельная приёмка.

## Simplicity Check

- **Viable alternatives:**
  1. Один срез на оба исхода — заказчик не принимает «план доводится сам» отдельно от «повтор не плодит программы подсчёта».
  2. Отдельный срез на скрипт без вызова — нет наблюдаемого повтора.
  3. Выбрано: два среза по двум исходам постановки, задачи внутри среза по файлу и аспекту.
- **Selected simplest viable design:** задачи повторяют файлы `## Slices`; сверка сохранённых сценариев сидит в `S<N>.<M>`, не в отдельной приёмке.
- **Why not simpler:** без задач на шаблоны и правило общения лимит двух дописок останется в чате; без вызова скрипта из старта, просмотра и закрытия повтор проверки может пройти, а соседние команды снова посчитают суммы разово.

## Покрытие Scenario

Все 60 `#### Scenario:` четырёх дельт покрыты Primary, optional в `S<N>.accept` или сверкой `S<N>.<M>`. Раскладка совпадает с таблицей `design.md` `## Slices`.

| Срез | Primary | Optional в accept | Сверка `S<N>.<M>` |
|---|---|---|---|
| S1 | «План доводится без пустого вопроса» | 22 сценария цикла, фильтра, глубины и старта | 20 сохранённых веток в `S1.26` |
| S2 | «Неизменный план совпадает» | 8 сценариев сумм, кэша и повтора | вывод скрипта в `S2.10`; 8 сохранённых веток в `S2.11` |

## Self-check

| Проверка | Исход |
|---|---|
| Два `# Срез S<N>` | да |
| У каждого `**Primary acceptance:**` | да |
| Ровно одна `S<N>.accept` | да |
| Маркер `<!-- slice-gate -->` | да |
| User-spike в `S<N>.<M>` | нет |
| Задачи по kit-skill-collapse | нет |
| Смена карты серии / `model-selection.mdc` | нет |
| Разовые скрипты сумм | запрещены в `S2.1` |

## Источники

- `proposal.md` — Why, What Changes, Acceptance Criteria, Scope.
- `design.md` — Decisions 1–9, `## Slices`, Primary обоих срезов.
- `specs/**/spec.md` — 60 Scenario.
- `reports/architecture-2026-12-25-kit-verify-redundancy-slices.md` — покрытие и чеклист приёмки.
- `.cursor/rules/vertical-slices.mdc`, `.cursor/rules/task-readability.mdc`.
