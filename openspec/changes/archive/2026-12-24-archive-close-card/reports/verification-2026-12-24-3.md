---
verify_mode: pre-apply
change: archive-close-card
date: 2026-12-24
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: no-question-disputed-not-saved
      summary: "При закрытии вопроса о фактах нет. Бесспорные факты сохраняются. Спорный факт не сохраняется и не спрашивается."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Закрытие сейчас спрашивает согласие, когда кандидаты есть", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:268"}
    - id: stale-anchor-not-saved
      summary: "Если эта заявка правила файл якоря и текущий текст якоря вывод факта не подтверждает, факт не сохраняется и не спрашивается."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Закрытие не проводит новое обследование кода; проверка якоря смотрит текущий текст", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:258"}
    - id: command-follows-view
      summary: "Команда разбора после закрытия следует правилу просмотра: наименьший номер среди всех шагов, которые можно начинать."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Просмотр называет следующим узел с наименьшим номером среди тех, которые можно начинать", anchor: ".cursor/skills/openspec-status/SKILL.md:28"}
    - id: packet-writes-queue-once
      summary: "После всех переносов пакетное закрытие один раз обновляет очередь каждой затронутой серии и карточку серии не печатает."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Навык закрытия ограничивает карту одиночным закрытием; пакет выполняет полный протокол одиночного закрытия", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:315"}
  refuted_premises: []
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-24T19:13:53"
    design.md: "2026-12-24T19:14:34"
    tasks.md: "2026-12-24T19:14:13"
    specs/change-series-roadmap/spec.md: "2026-12-24T19:13:37"
    specs/knowledge-fact-recording/spec.md: "2026-12-24T19:13:35"
  last_challenge_at: "2026-12-24T19:21:00+09:00"
  artifact_hashes:
    proposal.md: 6acc43483d73a700999130e5ac4bba3159863169aecd6f01dd74f60b90fd220d
    design.md: cb2500377288044513cbe13db185055f4477f2a9a394a80cad63ae6481bb2fc6
    tasks.md: 08985cda4830945b4b40894f0340edcfa66fb3a2787c00780f4f25ade7482d0c
    tasks.md#normalized: 08985cda4830945b4b40894f0340edcfa66fb3a2787c00780f4f25ade7482d0c
    debug.md: 4c2ab036634be36c4119d6de54c0a0b62419a5f1b909471bf7bfffde8a79da8d
    debug.md#without-slice-gate: 4c2ab036634be36c4119d6de54c0a0b62419a5f1b909471bf7bfffde8a79da8d
    specs/change-series-roadmap/spec.md: e784468ec7a8e0a9942fb00106991ed0ae5aca08f96363528e41c15e01a543ec
    specs/knowledge-fact-recording/spec.md: bfe8048968cfa8148876f16a8aac8ee22cbd1bdd289818d549b5b0135c833592
    design.md#axis: facc5f3c88413ecda470603df6560f0a86bd3dd18b5f9ad237656b11b42b738a
    design.md#chosen-variant: 69a269b4a754d7e0747f2be0aa8840c3947f35e93d8d1310c13d0aa04b0c7460
    design.md#verify-decisions: e556f87d442b7cb12669e3d6d6803b63144af898321fcee64fbd9549c3dd4e53
    proposal.md#why: 5501492fcd32c43566673901d920f0ecb51c891e6ec166d0d045304a377a04ac
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: fde7bc5b3e78d72c634f8d8f91cfe3f642207413919ffd32e2a5a476245939a0
    specs/change-series-roadmap/spec.md#requirement:Закрытие записывает состояние шагов в очередь, смена имени папки карту не меняет: 2ef64c6bd4ab3ad84e11993ccf713157aee80d5ac088681db69cfe359f3f49fa
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: e9f0a6962ac5458f3e5ad499148e49a9d37def49774b6750eae62a9d03ce452a
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: c856253289c8130984526a87321ce6ad6ab445c2203c00af5f139ec2fd4aff3d
    specs/change-series-roadmap/spec.md#requirement:Пользовательский порядок не обещает лишних шагов карты: 2341030800c796bee745964a147c6c2a8542714b1c7c1e98a6fc4b07fa8ad076
    specs/change-series-roadmap/spec.md#requirement:Карточка закрытия шага серии называет закрытый и доступный шаг: dc3b3dac9e1507b8bf81518c21007b02f49238aeca6f7f225c0c86de43763530
    specs/change-series-roadmap/spec.md#requirement:Команда разбора следующего шага ждёт согласия: 907c30fa748f0d89827ec3c87ee2550fe4e1c539234a951dcbea1763d2f7e0d9
    specs/knowledge-fact-recording/spec.md#requirement:Первая запись создаёт факт и список: e29c7ee04c06a35ff41610106c3bd665ecd9a37946edfd538550c9facfa59fd1
    specs/knowledge-fact-recording/spec.md#requirement:Нечитаемый список останавливает запись: 19461e6cda251df4ccbdfad950cfb2a729b41746e7e5660c086aa4d18f2de79b
    specs/knowledge-fact-recording/spec.md#requirement:Закрытие сохраняет бесспорные факты без вопроса: 97cd60060199967056e798bf9b9b9c70f5432927c15499a06ce60808ae75e966
    specs/knowledge-fact-recording/spec.md#requirement:Спорный факт при закрытии не пишется и не спрашивается: c47bfb2fd3dc17025fa416b2c3b178cf287e6b314364b7ab99db650045ef96ff
    specs/knowledge-fact-recording/spec.md#requirement:Отдельная запись факта сохраняет согласие: 7037d9fb0614a4af595b6eed3121a6d1d290de8e2b16886f29bd769cdefe4aef
    tasks.md#slice:S1: ef3059c9a5a7ca76fd84f2cad83f7435b9c0c62b30e17274378459dbc7673006
    tasks.md#slice:S2: 59514c4c2e288445b47011aa50ad5505db12a5143a124bfeabcf2f49cb1f7610
  extend_fingerprints:
    "Extend — 2026-12-24": 933d85c5ecb02e23bcc9bcb50f9ee60a40e6ba14663f2764304f09a04c82200c
    "Extend — 2026-12-24 — repair": 7381120b5aab76f2b92cda590460154eb671c0a4fcc2b63aa6ae3af10979e916
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints:
    no-question-disputed-not-saved: c628e39ccd6239ab8b4a95a2f0ee9d1d82e62459e6746fdfaad8c8a13f1e7fae
    stale-anchor-not-saved: b14266b38cc927c321385c33df0f877da45972c9c265b9fc099b9335f28a87c3
    command-follows-view: 3c27c8786682a1cd5060b3827973246ad05c033c287f893f03bd90221df5841b
    packet-writes-queue-once: 8ff508cb7e06c235484bf3213967a6fa9da6d9d45d4e3bbc19ced3b7163c5979
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: a8a498d10443443c40111993dbc98e83382040c697a0c26f6d8fd49777aefa43
    .cursor/rules/vertical-slices.mdc: 8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: post-repair-full
    slice-gate-markers: post-repair-full
    user-task-contract: post-repair-full
    external-contract-schema: post-repair-full
    external-validity: post-repair-full
    scenario-coverage: post-repair-full
    code-truth: post-repair-full
    precedent-regression: post-repair-full
    loop-detection: post-repair-full
    problem-solution-trace: post-repair-full
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: closed-decisions-with-premise
    simplicity-check: always-recompute
---

## Резюме для разработчика

archive-close-card — можно запускать apply.

Закрытие сохраняет бесспорные факты без вопроса, очередь серии обновляется по папкам, карточка ведёт к разбору ближайшего шага, который можно начинать.

**Следующий шаг:** `/opsx:apply archive-close-card`

При пакетном закрытии итог может не назвать сохранённые факты заголовками.

Полный отчёт: openspec/changes/archive-close-card/reports/verification-2026-12-24-3.md

План меняет тексты закрытия заявки, записи фактов, повторного извлечения, пакетного закрытия, разбора, правила формата базы знаний, стиль короткого ответа, правила лимита чата, краткий старт и частые вопросы. Код конфигурации не затрагивается. Отдельная запись факта и повторное извлечение по-прежнему ждут согласия. Просмотр серии карту не правит. Пакет блок серии не печатает.

## Что меняется в постановке

**Расширение / конфигурация:** тексты поставки kit, не `src/`.

**Точки изменения:**

- навык закрытия — запись фактов без вопроса, запись состояния шагов, карточка и команда разбора
- навык записи фактов, повторного извлечения, пакетного закрытия и разбора
- правило формата базы знаний, стиль ответа, краткий старт, частые вопросы
- правила лимита чата — исключение для карточки закрытия шага серии
- новое решение с заменой частей ADR-0034 и ADR-0037

**Что НЕ меняется:** отдельная запись факта и повторное извлечение по-прежнему ждут согласия. Просмотр серии карту не правит. Пакет блок серии не печатает.

**Связанные ADR / KB / архив:** ADR-0034, ADR-0035, ADR-0037; архивы `2026-12-17-false-taxonomy-block`, `2026-12-23-series-roadmap-status`, `2026-12-23-series-workflow-docs`, `2026-12-23-series-hint-and-verify`.

### К сведению

- При пакетном закрытии факты сохранятся без вопроса, а итог пакета сейчас не поручает назвать их заголовками. Одиночное закрытие заголовки называет.
- Правило формата базы всё ещё говорит о замене при пересечении якорей; тот же якорь в постановке — путь и имя, не весь файл.
- У якоря события и запроса нет поля пути: файлом якоря считается место, где найдено значение или сигнатура.
- Строки «нет таксономии» и пересборки списка в навыке закрытия ещё содержат «Дальше»; при команде разбора в карточке второй такой строки быть не должно.
- Пропуск инвариантного факта в задаче шага 5.5.b не велит писать причину в заметки заявки; для обычных фактов это уже сказано.
- Сценарий ответа `архив` в спецификации ясности чата описывает прежний короткий итог; для шага серии итогом станет карточка, а само слово `архив` работает как раньше.
- По файлу очереди позже может не быть видно, на какой момент записано состояние: создание следующей заявки карту не меняет. Просмотр по-прежнему показывает папки.
- Три требования длиннее 500 знаков: обычная проверка формата это не останавливает.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. 25 открытых отметок, 0 закрытых, slice-gate на месте, незакрытых ограждений нет, `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-24-4.md`, WARNING, critical 0, warning 1. W1 `requirement-clause-uncovered`: требование называет сохранённые факты заголовками для закрытия вообще; S1.5 правит шаг 7 одиночного закрытия; S1.10 сверяет пакет и итог пакета не поручает. Критерии срезов 1–11 OK, 47/47 сценариев. `openspec validate archive-close-card --type change`: exit 0, три предупреждения длины. Code-truth: символов процедур 1С нет; `openspec/project.md` нет. Precedent: INFO `precedent-documented`, Blast Radius заполнен; новый ADR ещё не создан, `load-bearing-adr-bypass` не сработал. `_index.yaml` нет. External validity: PASS, реестра нет, нового структурированного события нет. User Task Contract: подстрока «на стенде» только в «без прогона на стенде» у S1.11 и S2.11; это запрет стенда для агента. Маркеры ручной конфигурации: «шаг в Конфигураторе» — имя исключения.
- **Layer 2.5 (Loop Detection):** PASS. Два `## Extend — 2026-12-24`. Первое упоминание G1–G4 — user-extend. Repair — первое переоткрытие G1/G2/G3/G8/G9/G10, TopicReopen = 1, стоп при ≥ 2. PatchRounds(S1)=2, PatchRounds(S2)=2, порог 3. Slice Gate Decisions нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 47 сценариев названы в design `## Slices` и в tasks. Implementation-leak маркеров нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** APPROVE. Отчёт `reports/design-challenge-2026-12-24-3.md`. Trigger: axis-hash-changed после repair. Остатки G1, G2, G8, G10 и новый G11 не держат разработку. G4, G6, G7 закрыты. G5 принят риском. Альтернативы автозамены факта и сверки якоря каждого факта помечены reopen-blocked и не поднимались. Предпосылки закрытых решений не опровергнуты: archive `:268` спрашивает, `:258` не обследует код, knowledge-add `:195` смотрит текущий текст, status `:28` берёт наименьший номер, archive `:315` ограничивает карту одиночным закрытием, bulk `:16` выполняет полный протокол.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт `reports/architecture-task-readiness-2026-12-24-3.md`, blocking_gaps пуст. Trigger: текст задач изменился. Модель вызова не задавалась. Критерий 7 без SUBOPTIMAL.

### Каскад дельты

- **verify_depth:** full
- **recomputed:** все check_id — cache miss после repair, новые сценарии, смена оси
- **reused:** none
- **escalated:** QC, design-challenge, task-readiness

### Авто-исправлено (Layer 1)

не применялось

### Post-challenge classifier

- Layer 4 APPROVE — не блокирует apply
- остатки G1, G2, G8, G10, G11 и QC W1 — к сведению, не Repair Loop: вердикт GO, WARNING слой 2 apply не держит
- drop: автозамена записанного факта; сверка якоря каждого факта
- G5: к сведению

## Источники

- `reports/quality-control-2026-12-24-4.md`
- `reports/design-challenge-2026-12-24-3.md`
- `reports/architecture-task-readiness-2026-12-24-3.md`
- `reports/verification-2026-12-24-2.md`
- alerts: `requirement-clause-uncovered`, `precedent-documented`
