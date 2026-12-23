---
verify_mode: pre-apply
change: series-hint-and-verify
date: 2026-12-23
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: WARNING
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
    - id: duplicate_name_asks_series
      summary: "Если то же имя папки записано у узлов нескольких серий, проверка называет эти серии и спрашивает, какую проверять. До ответа разработку не начинать. После выбора действует правило одной серии. Карта не меняется."
      closed_at: "2026-12-23T14:50:50+09:00"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "Создание и закрытие при нескольких сериях с тем же именем называют серии и ждут выбора одной. Прежний план проверки старт в этом случае не запрещал."
        anchor: ".cursor/skills/openspec-new-change/SKILL.md:185"
    - id: one_name_one_series
      summary: "Имя заявки стоит только в одной серии. Занятое имя не записывают и выбирают другое свободное. Проверка серию не спрашивает, разработку не разрешает и карту не меняет. Заменяет решение спрашивать, какую серию проверять."
      closed_at: "2026-12-23T16:11:00+09:00"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "Сейчас одно текущее имя проверяется только внутри одной серии. Между сериями повтор имени допускается."
        anchor: "openspec/changes/archive/2026-12-23-series-roadmap-status/design.md:121"
  refuted_premises: []
  open_decision_id: null
  decision_round: 3
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-23T18:30:16"
    design.md: "2026-12-23T17:21:57"
    tasks.md: "2026-12-23T17:21:30"
    specs/change-series-roadmap/spec.md: "2026-12-23T17:21:05"
    specs/contract-staleness/spec.md: "2026-12-23T17:01:23"
    specs/pipeline-light-route/spec.md: "2026-12-23T17:01:21"
    debug.md: "2026-12-23T17:22:10"
  last_challenge_at: "2026-12-23T17:40:00+09:00"
  artifact_hashes:
    proposal.md: "c41fcaf710edeb8018b0ef19a8e4d631c1a86ca8b404cfa22ec834ba7edb9c8c"
    proposal.md#why: "6f94dffa766c0e8a688b36c4ee3f86966506585e3da53431c912a9729caf0639"
    design.md: "1b1333e551765abee7b786ebb6775178fcd4b3c260f3a65227186c318be495ec"
    design.md#axis: "18162223866bb7906549c2aaf8b8e2ad42a1e8eb578e89872fe12d8b7d41ae10"
    design.md#chosen-variant: "d517f958108223574fe75bfae7d6ee5ea27b5b1ee6b4cbe23b355419e4fba932"
    design.md#verify-decisions: "6a3f39520162848502fea30d46d5fafb977f56e47dff116be2c627bedd476c02"
    tasks.md: "a04fed56075991cf3ea02cdcf268967f42ae7227b82b5a89e8b2dcc6f3944886"
    tasks.md#normalized: "a04fed56075991cf3ea02cdcf268967f42ae7227b82b5a89e8b2dcc6f3944886"
    tasks.md#slice:S1: "cbfed41db53b5a6f0c1703eef90f2e68339d3c593f1c1534028f491ad86c6d96"
    tasks.md#slice:S2: "b8954b6996c451edcaa698ade640169c15d202805c4e9a5955e23b9e15330b53"
    tasks.md#slice:S3: "3a528896621886553aeccc85b974bc277bafcb50a653d082535ba287b4850351"
    specs/change-series-roadmap/spec.md: "098d0c5d5d1137edaf5808dc7ccf0ad69647358eaab329ddff36fab75c11c94e"
    specs/change-series-roadmap/spec.md#requirement:Разбор подсказывает серию, когда одной заявки мало: "0165d169e06a26fac93000914f290f227c851a6c1de96d8f4dd029dc88faa691"
    specs/change-series-roadmap/spec.md#requirement:Проверка узла серии не пускает в разработку раньше времени: "f4c8537a07ba28f70315ff5ae935465cd36920eb9439ba8b91e8d1aa5f544332"
    specs/change-series-roadmap/spec.md#requirement:Имя заявки стоит только в одной серии: "06415714dd11036c9eb7b5755d909b1461012cb2069f57c12b8e7c0ddf008348"
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: "abc425f6d12248771d8d345f2897d29b64c52207f829a3ee1ac7888f679e4c09"
    specs/change-series-roadmap/spec.md#requirement:Создание заявки карту молча не меняет: "4778bb3cce05009fc5e8f377e904be8cc4b6faba406c9c9943021a39a56860b2"
    specs/contract-staleness/spec.md: "7a27122a0b8f4bfeefbf68e637436a04d574d0646dbd3b03fcb66cc75b4ae917"
    specs/contract-staleness/spec.md#requirement:Совпадение узлов не останавливает разработку: "54ada5e108a50ee07134395105171c0061c3b8eba1533edca8e24c55eead4736"
    specs/pipeline-light-route/spec.md: "41f3052cba5bb64115e9123b65d45c36e73910cc25d7160756d62912026ada41"
    specs/pipeline-light-route/spec.md#requirement:Замена значения проходит без проверки: "418385b855b9c9ff895401328eb937193de18889f5dd5c1a3a5a773f31066cbc"
    specs/pipeline-light-route/spec.md#requirement:Починка с прежним результатом идёт на реализацию: "25824dcfbab3b5a5389e14afe92752c91aecfa46ce9c525ebb22cd7f5436ad26"
    specs/pipeline-light-route/spec.md#requirement:Проверка после замены значения не уходит в полный разбор: "1d2c5b4b6a0eaabcdb7525b806b550101c476a00be675393a007fc542c37e545"
    debug.md: "d93955f9fca14b80548ecb3ad63fb7bc91ccc2b08a6e45e78e5e944b7251d46a"
    debug.md#without-slice-gate: "d93955f9fca14b80548ecb3ad63fb7bc91ccc2b08a6e45e78e5e944b7251d46a"
  extend_fingerprints: {}
  promise_unchanged: []
  external_contract_digest: "655c7fd1dedf35249530257bc2c7f8687f0e0f9d871ab1e315c32de05a35d02d"
  decision_fingerprints:
    verify_blocks_unready_node: "d0f7a7ed0326afdee6fc17c88eb8d548116f135af76a2cffd00adc049bec5189"
    duplicate_name_asks_series: "d675da1a660624c4c204a99d6185c1ae4ad331ba1a379f9d381ee7a4a4d274ff"
    one_name_one_series: "47f74227f6456e70323b7fcb2c2945a8608b8dc5ba9d715f0547955f39d0af4e"
  rules_versions: {}
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: tasks-unchanged-checkboxes
    slice-gate-markers: tasks-unchanged-markers
    user-task-contract: none
    external-validity: contract-unchanged
    scenario-coverage: spec-scenario-added
    code-truth: kit-paths
    precedent-regression: modified-requirements-documented
    loop-detection: resolved-redesign
    problem-solution-trace: spec-changed
    design-challenge: axis-and-scenario-outcome
    task-readiness: tasks-s3-text-changed
    premise-reconciliation: no-new-reports
---

## Резюме для разработчика

series-hint-and-verify — можно запускать apply.

Уже зафиксировано: проверка шага серии не разрешает разработку, пока шаг нельзя начинать. Одно имя заявки стоит только в одной серии.

Разбор большой работы сам подсказывает серию и без отдельного подтверждения карту не пишет. Проверка шага серии смотрит карту и не пускает в разработку, пока соседний шаг не закрыт. Если то же имя уже стоит больше чем у одного узла, создание каталог не открывает, даже когда человек назвал одну из этих серий.

**Следующий шаг:** `/opsx:apply series-hint-and-verify`

Если имя стоит у двух чужих шагов, а человек назвал третью серию, в тексте рядом два правила; на запись навыка это не мешает, уточнение можно внести при реализации среза имени.

Полный отчёт: openspec/changes/series-hint-and-verify/reports/verification-2026-12-23-7.md

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются навыки кита.

**Точки изменения:**

- `.cursor/skills/openspec-explore/SKILL.md` — разбор подсказывает серию; исследование шага читает имя папки из очереди и называет его в команде создания; занятое имя в другую серию не записывают.
- `.cursor/skills/openspec-verify-change/SKILL.md` — прямая проверка узла читает карту и не разрешает разработку, пока шаг нельзя начинать.
- `.cursor/skills/openspec-new-change/SKILL.md` — имя ищут до каталога; заявка исследованного шага создаётся под именем шага; при повторе имени каталог не создают, даже если человек назвал одну из этих серий.

**Что НЕ меняется:** реализация одной заявки каталог серий не открывает; просмотр с именем карту не открывает; тексты краткого старта эта работа не меняет; навык закрытия при уже существующем повторе по-прежнему называет серии и ждёт выбора.

**Связанные ADR / KB / архив:** ADR-0033…ADR-0037 сохраняются. Вторая фраза Decision 4 архива `2026-12-23-series-roadmap-status` отменяется разделом радиуса отмены. ADR-0020 сохраняется для входа в разработку, границы среза и закрытия; прямая проверка узла — узкое исключение. Базы знаний нет.

### К сведению

- Маркеров ручной конфигурации 1С нет.
- Предпосылки двух действующих закрытых решений не опровергнуты.
- Предупреждения проверки дельт про длинный текст требований apply не держат.
- Другое имя после исследования шага по-прежнему даёт два исхода в тексте; обычный ход, когда команда создания несёт имя папки шага, этим не ломается.
- В требовании закрытия остаётся упоминание выбора серии при создании. Навык закрытия эта заявка не меняет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1:** PASS. Чекбоксы, три `slice-gate` и ограждения на месте. `form_mode: n/a`. Все рабочие задачи `[ ]`.
- **Layer 2:** WARNING. QC `reports/quality-control-2026-12-23-8.md`: S1 и S2 reused; S3 23/23. Новый сценарий «После выбора серии при совпадении имени карту не меняют» покрыт S3.2 и S3.3. E1 не закрыт (другое имя после исследования шага). Новые E8/E9 — SUGGESTION. User Task Contract: none. Precedent: `precedent-documented` — Blast Radius покрывает MODIFIED создания, узлов карты, совпадения узлов, замены значения, починки и короткой проверки. External validity: PASS, `EC-one-name-one-series` confirmed. Code-truth: символов BSL нет, пути навыков существуют. `openspec validate`: valid.
- **Layer 2.5:** PASS. Slice Gate Decisions нет. Петля ранее разобрана `reports/architecture-loop-redesign-2026-12-23.md` и ответом человека про одно имя. Дополнение names-scenario закрывает G30, TopicReopen на этом проходе не растёт.
- **Layer 3:** PASS. 64 сценария дельты названы в `## Slices` и в задачах. implementation-leak нет. Why покрыт требованиями. Сироты сценария основной спеки в MODIFIED создания больше нет.
- **Layer 4:** APPROVE. `reports/design-challenge-2026-12-23-8.md`. G30 закрыт текстом; цитата `specs/change-series-roadmap/spec.md:147-150` сверена. Остаток G32/G33 и прежние хвосты старт не держат. Равноправных путей нет. Premise conflicts нет.
- **Layer 5:** WARNING. `reports/architecture-task-readiness-2026-12-23-8.md`. ГОТОВО. Блокирующих пробелов нет. G32/G33 — SUGGESTION. Уже учтённый G25 остаётся WARNING и старт не держит. Критерий 7 OK.

### Классификация Repair Loop

Repair не запускался. Вердикт GO. Остаток — уточнения внутри закрытых решений, их можно записать при реализации S3.2.

### Авто-исправлено (Layer 1)

не применялось

## Источники

- `openspec/changes/series-hint-and-verify/reports/quality-control-2026-12-23-8.md`
- `openspec/changes/series-hint-and-verify/reports/design-challenge-2026-12-23-8.md`
- `openspec/changes/series-hint-and-verify/reports/architecture-task-readiness-2026-12-23-8.md`
- Алерты: G30 closed by delta scenario; QC E1 other name after researched step; readiness G32 third series order; readiness G33 close-requirement mention
