---
report_type: architecture
generated_at: 2026-12-26
agent: onec-code-architect
mode: task-decomposition
scope:
  change: kit-series-remarks
  slices: [S1, S2]
  files:
    - openspec/specs/change-series-roadmap/spec.md
    - .cursor/skills/openspec-status/SKILL.md
    - .cursor/skills/openspec-archive-change/SKILL.md
    - .cursor/skills/openspec-explore/SKILL.md
    - .cursor/skills/openspec-new-change/SKILL.md
    - .cursor/docs/opsx-output-style.md
    - .cursor/docs/quick-start.md
    - .cursor/docs/faq-kit.md
  modules: []
  capabilities: [change-series-roadmap]
related_reports:
  - reports/architecture-2026-12-26-slice-decomposition.md
  - reports/architecture-2026-12-26-kit-series-remarks.md
  - reports/exploration-2026-12-26-kit-series-live-texts.md
  - reports/exploration-2026-12-26-kit-series-next-step.md
confidence: high
open_questions_count: 0
superseded_by: null
---

# Декомпозиция задач — kit-series-remarks

Kit-заявка: правки текстов комплекта. Кода 1С, форм, макетов и `.bsl` нет. Приёмка — чтение живых текстов и прогон команд в репозитории кита. Ручного конфигурирования нет. Прогон команд на границе среза входит в `S<N>.accept`.

Полный список задач: `openspec/changes/kit-series-remarks/tasks.md`.

## KB references

- Discovery выполнен, совпадений нет. KB-ID для `used` / `conflict` нет.
- Пустой набор фактов: not relevant — на состав задач и Primary не влияет.

## Срезы и задачи

| Срез | Рабочие задачи | Приёмка | Зависимости среза |
|---|---|---|---|
| S1 Следующий шаг начинается ответом «да» | S1.1–S1.12 | S1.accept | нет |
| S2 Заявка шага получает имя из очереди | S2.1–S2.4 | S2.accept | нет |

Порядок apply удобнее S1, затем S2. Задачи S2 не ждут подписи S1.

Общий файл `.cursor/skills/openspec-explore/SKILL.md` зависимость приёмки не создаёт: S1.4 расширяет входы чтения брифа, S2.2 закрепляет имя папки в исходе создания.

Живую спеку S1.1 синхронизирует по требованиям среза S1. Требование имени папки S2.1 синхронизирует само, чтобы S2 принимался без S1. Если S1.1 уже перенёс всю дельту, S2.1 только сверяет.

Не меняются: карта серии, бриф узла 4, словарь, `AGENTS.md`, `README.md`, обёртки команд.

## Покрытие Scenario

35/35. Blocking — только Primary каждого среза. Остальные Scenario — optional в `S<N>.accept` или сверка `S<N>.<M>` по тексту, как в `design.md` § Покрытие Scenarios.

## Simplicity Check

- **Viable alternatives:**
  1. Один плоский список без срезов: все правки текстов, одна приёмка в конце.
  2. Два среза как в `design.md`: S1 — старт шага ответом «да»; S2 — имя папки из очереди. Внутри среза одна задача на файл и аспект, сверки сценариев, которые заявка не меняет, отдельными `S<N>.<M>`.
  3. Три среза: подсказка видна; согласие читает бриф; тексты поставки и имя папки.
  4. Слить все правки одного файла в одну задачу: один навык исследования на оба среза, один стиль вывода на просмотр и закрытие.
  5. Вынести синхронизацию живой спеки в отдельный подготовительный срез без пользовательского исхода.
- **Selected simplest viable design:** вариант 2. Два независимых исхода. Внутри S1 каждая правка — один файл и один аспект: спека S1, просмотр, закрытие, три входа брифа, стиль закрытия, стиль просмотра, краткий старт, частые вопросы. Сверки закрывают сценарии, которые заявка не меняет. S2 держит спеку имени, исход разбора, порядок чтения очереди в создании и сверку уникальности.
- **Why not simpler:** вариант 1 прячет два исхода `## Результат` и откладывает приёмку. Вариант 3 оставляет подсказку без чтения брифа и путь «да» без живой команды. Вариант 4 смешивает аспекты одного файла: стиль закрытия и стиль просмотра; чтение брифа и имя папки в создании. Вариант 5 даёт срез без пользовательского исхода: синхронизация спеки нужна внутри среза, чей Primary на этот контракт опирается.
- **Complexity budget:**
  - Files touched: 8
  - Hooks/intercepts: 0
  - New procedures/functions: 0
  - Work tasks: 16
  - Accept tasks: 2
  - Conditional branches: три входа исследования; шаг можно начинать / нельзя; имя из очереди раньше имени из темы
  - New metadata objects: 0
  - New commands: 0
  - Slices: 2

## User Task Contract

От пользователя на границе среза — только `S1.accept` и `S2.accept`. В `S<N>.<M>` нет обязанностей на стенде, в отладчике и в информационной базе. Сверки — чтение живых текстов агентом.
