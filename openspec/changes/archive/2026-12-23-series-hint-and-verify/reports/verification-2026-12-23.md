---
verify_mode: pre-apply
change: series-hint-and-verify
date: 2026-12-23
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: FAIL
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: verify_blocks_unready_node
      summary: "Проверка постановки узла серии не разрешает разработку, пока шаг ещё нельзя начинать. Показ статуса без запрета старта отклонён."
      closed_at: "2026-12-23T14:14:00+09:00"
      source: explore-user-answer
      confirmed_by: user
      premise:
        claim: "Проверка постановки сейчас читает только файлы одной заявки и паспорт. Прошлая работа серии оставила соседние узлы вне этой проверки."
        anchor: "openspec/changes/archive/2026-12-23-series-roadmap-status/design.md:77"
  refuted_premises: []
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-23T14:26:04"
    design.md: "2026-12-23T14:27:08"
    tasks.md: "2026-12-23T14:29:19"
    specs/change-series-roadmap/spec.md: "2026-12-23T14:26:51"
    debug.md: "2026-12-23T14:26:05"
  last_challenge_at: "2026-12-23T14:42:00+09:00"
  artifact_hashes:
    proposal.md: "1b19efaea46e8def41174f2f729bdc361555f7d80abfdbdaa68c9546a858ba07"
    design.md: "ef9b21d5a4c2571c1bb2093523b1133a13b4b05cb3441a6e276d289e9215c119"
    tasks.md: "4cd098e578659c20b9dddf1e3278803e32414e541943ad4d0a0d0bc719d3787e"
    tasks.md#normalized: "4cd098e578659c20b9dddf1e3278803e32414e541943ad4d0a0d0bc719d3787e"
    specs/change-series-roadmap/spec.md: "875ce07b4d22cdd8792f0837fa9a5213f144f582fcb0d37dee789fed07fa43ae"
    debug.md: "3312ee6d1b0b12b4577c6258118a56f071595f45cfa9ac42d858939f743d0633"
    debug.md#without-slice-gate: "3312ee6d1b0b12b4577c6258118a56f071595f45cfa9ac42d858939f743d0633"
    design.md#axis: "fde8395ccfb0f0b6b9f52efc46b187bc19f6720d5c1e4746c13ce11a6e93f808"
    design.md#chosen-variant: "d517f958108223574fe75bfae7d6ee5ea27b5b1ee6b4cbe23b355419e4fba932"
    design.md#chosen-level: "844c5c1cacc4a06d1c58ef195d350bcc58cc8f018db72d5b3b6aaab56b2bafed"
    design.md#verify-decisions: "8038e579dbcd2c9c1ab0f0cb8991a890ae3f35f1e97a776e9d4a64373cd0eabd"
    proposal.md#why: "cabbe4fbdddc229411644a8701d942de446d1fc25eec84046c5bbe3ee70b3000"
    "specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало": "b042020b541a01b2cb9e93b9cd5b5f59ce184567bf8b257db4efa8f2f6298b0e"
    "specs/change-series-roadmap/spec.md#requirement:Проверка узла серии не пускает в разработку раньше времени": "249bfec3f695f09476223c97327b069744d2d1a819b3d4d23357a20ca42161ad"
    tasks.md#slice:S1: "44545a33fa08c1371245198da290cc754c72c8fb4980065cb7c8ba800a97acaa"
    tasks.md#slice:S2: "6f39273816d5c3b2140712cb52271138dc675b9a930db6ea6e7a321974a92040"
  extend_fingerprints: {}
  promise_unchanged: []
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints:
    verify_blocks_unready_node: "d0f7a7ed0326afdee6fc17c88eb8d548116f135af76a2cffd00adc049bec5189"
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: "64eb803c863ebb0571e26b932a2fb3cee5bf930b2f6f9c4d0c004fe93925743d"
    .cursor/rules/vertical-slices.mdc: "8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/code-truth-gate.mdc: "19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: first-full
    slice-gate-markers: first-full
    user-task-contract: first-full
    external-validity: first-full
    scenario-coverage: first-full
    code-truth: first-full
    precedent-regression: first-full
    loop-detection: first-full
    problem-solution-trace: first-full
    design-challenge: first-axis
    task-readiness: first-full
    premise-reconciliation: first-full
---

## Резюме для разработчика

series-hint-and-verify — до старта нужен ваш выбор: что делать, если одно имя заявки стоит в нескольких сериях.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока этот шаг ещё нельзя начинать.
Новый вопрос: при совпадении имени в нескольких сериях план только называет серии и старт не запрещает.

**Что решить: одинаковое имя заявки в нескольких сериях**

Если проверка не знает, какую серию смотреть, запрет раннего старта можно обойти: достаточно повторить то же имя в другой серии. Создание и закрытие в этом случае называют серии и ждут выбора одной (`.cursor/skills/openspec-new-change/SKILL.md:185`, `.cursor/skills/openspec-archive-change/SKILL.md:319`). План проверки сейчас старт не запрещает (`.cursor/skills/openspec-verify-change` ещё без этого правила; текст плана — `design.md:37`). Ответ решит, разрешать ли разработку до выбора серии.

- **A. Назвать серии и не останавливать старт** — лишнего вопроса нет, но повтор имени снимает запрет, даже если шаг в каждой серии ещё нельзя начинать.
- **B. Назвать серии и спросить, какую проверять** — до ответа разработку не начинать; после выбора действует обычное правило одной серии, карта не меняется. Один вопрос в редком случае.

**Следующий шаг:** ответьте в чате (A или B). После ответа постановку допишут и сверют изменённое.

Полный отчёт: `openspec/changes/series-hint-and-verify/reports/verification-2026-12-23.md`

План дописывает навык разбора `.cursor/skills/openspec-explore/SKILL.md` и навык проверки `.cursor/skills/openspec-verify-change/SKILL.md` вместе с шаблоном ответа. Код конфигурации не меняется. Остальные уточнения правила запрета (статус «в работе», повтор после закрытия зависимости, внутренние прогоны) допишутся после этого ответа, без нового вопроса.

## Решения до apply

### 1. Одинаковое имя заявки в нескольких сериях

**В чём проблема.** Запрет раннего старта можно обойти, если то же имя папки записано у узлов двух серий: проверка не знает, какую карту читать, и по текущему плану старт не останавливает.

**На что влияет.** Разработчик либо сразу продолжает постановку, либо сначала указывает серию, и до ответа разработка не начинается.

**Если выбрать A / B.** A — серии названы, разработка не останавливается, но повтор имени снимает запрет. B — до выбора серии разработка не начинается, зато запрет не обходится.

**Что в коде сейчас.** Создание при нескольких сериях с тем же именем называет серии и не пишет узел, пока человек не выбрал одну (`.cursor/skills/openspec-new-change/SKILL.md:185`). Закрытие показывает доступные узлы только после выбора одной серии (`.cursor/skills/openspec-archive-change/SKILL.md:319`). Проверка постановки каталог серий не читает (`.cursor/skills/openspec-verify-change/SKILL.md:149-157`).

**Что предлагает план.** Назвать серии, пару не угадывать, карту не менять (`design.md:37`). Задача S2.3 добавляет: старт по чужой карте не запрещать, пока серия не выбрана. Сценарий дельты про исход старта молчит.

**Почему это развилка.** Оба исхода выполняют уже сказанное «назвать серии и не угадывать пару» и расходятся в том, разрешена ли разработка до выбора.

**Варианты решения.**

- **A. Назвать серии и не останавливать старт** — проверка перечисляет серии; запрет раннего старта в этом случае не применяется.
- **B. Назвать серии и спросить, какую проверять** — до ответа разработку не начинать; после ответа действует правило одной серии.

**Что изменится после выбора.** В `design.md`, дельту `specs/change-series-roadmap/spec.md` и задачу S2.3 запишется выбранный исход. Остальные уточнения запрета допишутся тем же проходом.

**Источники** *(техническое):* `reports/design-challenge-2026-12-23.md` G6; `duplicate-name-start`.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются навыки кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — после исследования разбор подсказывает серию, когда одной заявки мало, и папку без подтверждения не пишет.
- `.cursor/skills/openspec-verify-change/SKILL.md` — для узла одной серии проверка читает карту и не разрешает разработку, пока шаг нельзя начинать.
- `.cursor/skills/openspec-verify-change/templates/chat-summary.md` — в ответе видны место шага и причина запрета.

**Что НЕ меняется:** реализация одной заявки каталог серий не открывает; просмотр с именем карту не открывает; краткий старт этой заявкой не правится.

**Связанные ADR / KB / архив:** ADR-0033…ADR-0037 сохраняются. Вторая фраза Decision 4 архива `2026-12-23-series-roadmap-status` отменяется разделом Blast Radius. Базы знаний нет.

### К сведению

- Маркеров ручной конфигурации нет.
- Секции внешнего контракта нет, нового структурированного события нет.
- Предпосылка закрытого решения не опровергнута: архив `design.md:77` и список входов навыка проверки каталог серий не открывают.
- Опора на прошлый контроль срезов: `reports/quality-control-2026-12-23.md`, новый полный контроль с нуля не создавался.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы, slice-gate, fences на месте. `form_mode: n/a`, задач форм нет.
- **Layer 2 (Internal Coherence):** PASS. QC: опора на `reports/quality-control-2026-12-23.md` (вердикт OK, 8/8 сценариев, Primary не менялся). User Task Contract pre-check: none. Code-truth: символов BSL нет, пути навыков существуют. Precedent: дельта ADDED; отмена второй фразы Decision 4 закрыта `## Blast Radius` — `precedent-documented`. External validity: PASS, реестра нет. manual-config: маркеров нет.
- **Layer 2.5 (Loop Detection):** PASS. Slice Gate Decisions и Extend нет. AcceptLoop=0, PatchRounds=0, TopicReopen нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт двумя Requirement, у каждого есть Scenario, сценарии названы в `## Slices`, у срезов есть рабочие задачи и один accept. implementation-leak нет. `comment_suffix` пуст, `marker_style: minimal`.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-23.md`. Trigger: first pre-apply, нет прошлого `last_challenge_at`. Classifier: G6 — decision (две живые ветви одного уже сказанного исхода); G1–G5, G7–G10 — implementation_invariant, в этот проход не чинятся, пока открыт decision. Closed axis `verify_blocks_unready_node` не переоткрывается. Premise conflicts нет.
- **Layer 5 (Implementation Readiness):** FAIL. Отчёт: `reports/architecture-task-readiness-2026-12-23.md`. Вердикт НЕ ГОТОВО, blocking G1 (стык решения 4 с тихим повтором и входом разработки). Критерий 7 OK, упрощение не требуется. После ответа на G6 этот пробел идёт в repair вместе с implementation_invariant Layer 4.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все check_id — первый прогон, кэша нет.
- **reused:** slice-coherence S1 и S2 — прошлый `quality-control-2026-12-23.md` в порядке, набор сценариев и Primary те же.
- **escalated:** design-challenge (first-axis); task-readiness (все задачи новые). QC не запускался.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Одна открытая тема: `duplicate-name-start` (G6). Repair-очередь после ответа: G1 (запрет по зависимостям и исключению, не по собственному статусу «в работе»), G2 (отпечаток серии до быстрого пути), G3 (разрешение держится до следующей проверки, вход разработки карту не читает), G4 (серию читает только прямой запуск проверки до завершения разработки), G5 (ответ «шаг ждёт» без вопроса и без автопочинки), G7 (признаки серии до перенаправления на новую заявку), G8 (согласие на подсказку — просьба, запись отдельным подтверждением), G9–G10 (исключения, цикл, переименование, пустые зависимости).

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23.md`
- Алерты: `duplicate-name-start`, implementation_invariant G1–G5 G7–G10, task-readiness G1, `precedent-documented`
