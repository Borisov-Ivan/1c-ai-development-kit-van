---
verify_mode: pre-apply
change: archive-close-card
date: 2026-12-24
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: no-question-disputed-not-saved
      summary: "При закрытии вопроса о фактах нет. Бесспорные сохраняются. Спорный факт не сохраняется и не спрашивается."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Закрытие сейчас спрашивает согласие, когда кандидаты есть", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:268"}
    - id: stale-anchor-not-saved
      summary: "Если эта заявка правила файл якоря и текущий текст якоря вывод не подтверждает, факт не сохраняется и не спрашивается."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Закрытие не проводит новое обследование кода; проверка якоря смотрит текущий текст", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:258"}
    - id: command-follows-view
      summary: "Команда разбора следует правилу просмотра: наименьший номер среди всех шагов, которые можно начинать."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Просмотр называет следующим узел с наименьшим номером среди тех, которые можно начинать", anchor: ".cursor/skills/openspec-status/SKILL.md:28"}
    - id: packet-writes-queue-once
      summary: "Пакет один раз обновляет очередь каждой затронутой серии и карточку серии не печатает."
      closed_at: "2026-12-24"
      source: verify-user-answer
      confirmed_by: user
      premise: {claim: "Навык закрытия ограничивает карту одиночным закрытием; пакет выполняет полный протокол", anchor: ".cursor/skills/openspec-archive-change/SKILL.md:315"}
  refuted_premises: []
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-24T19:00:58"
    design.md: "2026-12-24T19:03:05"
    tasks.md: "2026-12-24T19:02:57"
    specs/change-series-roadmap/spec.md: "2026-12-24T19:02:56"
    specs/knowledge-fact-recording/spec.md: "2026-12-24T19:01:03"
  last_challenge_at: "2026-12-24T19:20:00+09:00"
  artifact_hashes:
    proposal.md: 004c97a95939e49c097cb4c5c42500ffd9eb798daaeb7244e5ad7d6799eb9547
    design.md: f42362cdff7fa29c43b22a9b7eebc9516aa7ac2a77e6b050bd0548ca0bc4b057
    tasks.md: 4f4ffeaaf6f0e931b8ae991981955d81aed7727efff7feebea47a69851a0cb09
    tasks.md#normalized: 4f4ffeaaf6f0e931b8ae991981955d81aed7727efff7feebea47a69851a0cb09
    debug.md: 2599c775356d84e49cf26453a0e5c5dc30a988aef5cdadc27b2835b713dac289
    debug.md#without-slice-gate: 2599c775356d84e49cf26453a0e5c5dc30a988aef5cdadc27b2835b713dac289
    specs/change-series-roadmap/spec.md: c335993b50a0c3c118a2f5c977cf8a1c681721e7f6d93b8f0f35ef1cec69d795
    specs/knowledge-fact-recording/spec.md: f29063e87bbcc4f1e07d0a107f8d58f6b0b042c3352b76fbd07784545365a255
    design.md#axis: a004f7620df6f65fcb6fc9a9eb66977046b5ad9e5f7b67f92e490cd9363f247b
    design.md#chosen-variant: 69a269b4a754d7e0747f2be0aa8840c3947f35e93d8d1310c13d0aa04b0c7460
    design.md#verify-decisions: d19304c8496ea4394c58e94752859b4a8c885134a5d54ffba9b152e2d116cbbc
    proposal.md#why: 5501492fcd32c43566673901d920f0ecb51c891e6ec166d0d045304a377a04ac
    specs/change-series-roadmap/spec.md#requirement:Просмотр серии считает статусы по папкам: fde7bc5b3e78d72c634f8d8f91cfe3f642207413919ffd32e2a5a476245939a0
    specs/change-series-roadmap/spec.md#requirement:Закрытие и смена имени папки карту молча не меняют: 91e358df89d5748042f6f3b830236395423b57f1bca42a071ac23e17ea5d3098
    specs/change-series-roadmap/spec.md#requirement:Краткий старт показывает полный порядок работы с серией: e9f0a6962ac5458f3e5ad499148e49a9d37def49774b6750eae62a9d03ce452a
    specs/change-series-roadmap/spec.md#requirement:Узлы карты меняются только после подтверждения: c856253289c8130984526a87321ce6ad6ab445c2203c00af5f139ec2fd4aff3d
    specs/change-series-roadmap/spec.md#requirement:Пользовательский порядок не обещает лишних шагов карты: 2341030800c796bee745964a147c6c2a8542714b1c7c1e98a6fc4b07fa8ad076
    specs/change-series-roadmap/spec.md#requirement:Карточка закрытия шага серии называет закрытый и доступный шаг: ff8baaa2784ef6f7082ba380e7c430619f09998fd540dc71e7d11ea10b630172
    specs/change-series-roadmap/spec.md#requirement:Команда разбора следующего шага ждёт согласия: 99d347ed62bd492ffe537fc041ebe8c9f373dbabae24bb482a1be257aff2cc5e
    specs/knowledge-fact-recording/spec.md#requirement:Первая запись создаёт факт и список: e29c7ee04c06a35ff41610106c3bd665ecd9a37946edfd538550c9facfa59fd1
    specs/knowledge-fact-recording/spec.md#requirement:Нечитаемый список останавливает запись: 19461e6cda251df4ccbdfad950cfb2a729b41746e7e5660c086aa4d18f2de79b
    specs/knowledge-fact-recording/spec.md#requirement:Закрытие сохраняет бесспорные факты без вопроса: 74e6eeea6ab2bb717ad08ea7cb2d06cdde03430c404ff2eda840d6d3c79e8fbd
    specs/knowledge-fact-recording/spec.md#requirement:Спорный факт при закрытии не пишется и не спрашивается: 445e5fdc34585f80f6cab02aacf468a2e4208163f30386abe7389aa862b773dd
    specs/knowledge-fact-recording/spec.md#requirement:Отдельная запись факта сохраняет согласие: 7037d9fb0614a4af595b6eed3121a6d1d290de8e2b16886f29bd769cdefe4aef
  extend_fingerprints:
    "Extend — 2026-12-24": 933d85c5ecb02e23bcc9bcb50f9ee60a40e6ba14663f2764304f09a04c82200c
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
    hygiene-checkboxes: axis-and-scenarios-changed
    slice-gate-markers: axis-and-scenarios-changed
    user-task-contract: axis-and-scenarios-changed
    external-contract-schema: axis-and-scenarios-changed
    external-validity: axis-and-scenarios-changed
    scenario-coverage: axis-and-scenarios-changed
    code-truth: axis-and-scenarios-changed
    precedent-regression: axis-and-scenarios-changed
    loop-detection: axis-and-scenarios-changed
    problem-solution-trace: axis-and-scenarios-changed
    design-challenge: axis-hash-changed
    task-readiness: tasks-text-changed
    premise-reconciliation: closed-decisions-with-premise
    simplicity-check: always-recompute
---

## Резюме для разработчика

archive-close-card — apply пока нельзя: постановку нужно дописать до старта.

Выбранный порядок закрытия сохраняется: вопроса о фактах нет, спорный и уже неверный факт не пишутся, очередь серии обновляется, карточка ведёт к разбору. До разработки нужно уточнить несколько мест текста, иначе полезный факт может пропасть, неверный факт может записаться, а карточка может звать разбор шага, которого сама не описывает.

**Следующий шаг:** дописать постановку и проверить снова.

План меняет тексты закрытия заявки, записи фактов, повторного извлечения, пакетного закрытия, разбора, правила формата базы знаний, стиль короткого ответа, краткий старт и частые вопросы. Код конфигурации не затрагивается.

## Что доработать в постановке

### Рекомендации

- **Один якорь:** спор считать по совпадению пути и имени якоря, а не одного файла. Действующий факт — записанный до этого закрытия, со статусом `active` или `stale`, не из `_archive/`. Иначе новый факт о другой процедуре того же модуля молча пропадёт.
- **Правка файла якоря:** условие «эта заявка правила файл» оставить. Список `git diff <merge-base>...HEAD` бывает пустым, если правки уже в основной ветке. В сверку входят незакоммиченные файлы и файлы, названные в задачах или карте правок этой заявки. Сверять каждый факт без этого условия нельзя: закрытие не проводит новое обследование кода сверх сверки изменённого якоря.
- **Карточка и команда:** шаг, на который ведёт команда разбора, карточка называет всегда: номер, этап, цель и имя будущей заявки, даже если шаг был доступен до закрытия.
- **Лимит ответа:** карточка одиночного закрытия шага серии не сжимается до одной строки. Правила лимита чата входят в объём правки.
- **Заголовок требования:** в разделе изменяемых требований поставить новое имя, иначе проверка формата дельты не проходит.
- **Пакет и сверка:** пакет пишет состояние тем же правилом, что одиночное закрытие, и не затирает ручные исключения. Сверка сценариев узлов читает навык разбора после его правки.
- **Сохранённые и пропущенные факты:** итог называет заголовки фактов обоих шагов записи. Пропущенные факты записываются в заметки заявки и в чат не выводятся.

Равноправных развилок нет. Закрытые решения не пересматриваются.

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

- По файлу очереди позже может не быть видно, на какой момент записано состояние: создание следующей заявки карту не меняет. Просмотр по-прежнему показывает папки.
- Ссылки предпосылок в постановке указывали на соседние пустые строки; сами предпосылки держатся.
- Два требования длиннее 500 знаков: обычная проверка формата это не останавливает.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. 25 открытых отметок, slice-gate на месте, незакрытых ограждений нет, `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-24-3.md`, WARNING, critical 0. W1 `delta-rename-header-mismatch`: `openspec validate archive-close-card --type change` → ERROR `MODIFIED references old name from RENAMED`. W2 `undeclared-dependency`: S2.9 без правила S2.2; S2.11 без навыка разбора и без зависимости от S2.10. Code-truth: символов процедур 1С нет; `openspec/project.md` нет. Precedent: INFO `precedent-documented`, Blast Radius заполнен; новый ADR ещё не создан, `load-bearing-adr-bypass` не сработал. `_index.yaml` нет. External validity: PASS, реестра нет, нового структурированного события нет. User Task Contract: подстрока «на стенде» только в «без прогона на стенде» у S1.11 и S2.11; QC и task-readiness признали запретом стенда. Маркеры ручной конфигурации: «шаг в Конфигураторе» — имя исключения.
- **Layer 2.5 (Loop Detection):** PASS. Один `## Extend — 2026-12-24`. TopicReopen = 0. PatchRounds(S1)=1, PatchRounds(S2)=1. Slice Gate Decisions нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. 45 сценариев названы в design `## Slices` и в tasks. Implementation-leak маркеров нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт `reports/design-challenge-2026-12-24-2.md`. Trigger: axis-hash-changed, конфликт с архивным контрактом, риск прецедента. Post-challenge classifier: G1, G2 (узкая правка списка файлов, не сверка каждого факта), G3, G8, G9, G10, W1, W2 — `implementation_invariant`. Альтернатива «сверять якорь каждого факта» расширяет `stale-anchor-not-saved` и в ремонт не входит. Альтернатива автозамены факта — `reopen-blocked: no-question-disputed-not-saved`, dropped. G4, G6, G7 закрыты текстом. G5 не держит разработку. Предпосылки закрытых решений не опровергнуты: archive `:268` спрашивает, `:258` не обследует код, knowledge-add `:195` смотрит текущий текст, status `:28` берёт наименьший номер, archive `:315` ограничивает карту одиночным закрытием. Ссылки `:259` и `:194` указывали на пустые соседние строки.
- **Layer 5 (Implementation Readiness):** PASS. Отчёт `reports/architecture-task-readiness-2026-12-24-2.md`, вердикт готовности без блокирующих пробелов. Trigger: текст задач изменился. Модель вызова не задавалась.

### Каскад дельты

- **verify_depth:** full
- **recomputed:** все check_id — cache miss после user-extend
- **reused:** none
- **escalated:** QC, design-challenge, task-readiness

### Авто-исправлено (Layer 1)

не применялось

### Post-challenge classifier

- implementation_invariant → Repair Loop: G1, G2 (сохранить условие изменённого файла), G3, G8, G9, G10, QC W1, QC W2
- drop: автозамена записанного факта (`reopen-blocked: no-question-disputed-not-saved`)
- не ремонт: сверка якоря каждого факта (расширяет закрытое условие)
- G5: к сведению

### Remediation (auto-repair)

- alert: delta-rename-header-mismatch
- target: `specs/change-series-roadmap/spec.md` MODIFIED header; `tasks.md` S2 `Связь со spec`
- action: в MODIFIED поставить заголовок «Закрытие записывает состояние шагов в очередь, смена имени папки карту не меняет». RENAMED не менять. То же имя в tasks.md. Затем `openspec validate archive-close-card --type change` без ERROR.

### Remediation (auto-repair)

- alert: undeclared-dependency
- target: `tasks.md` S2.9, S2.11
- action: S2.9 — состояние считается тем же правилом, что шаг 6 одиночного закрытия; ручные исключения не затираются; зависимости S2.1, S2.2, S2.3. S2.11 — в файлы добавить `.cursor/skills/openspec-explore/SKILL.md`, зависимости S2.6, S2.8, S2.9, S2.10.

### Remediation (auto-repair)

- alert: implementation_invariant G1
- target: design решение 1; spec спорного факта; S1.3
- action: тот же якорь — совпадение пути и имени (для события, метаданных и запроса — значения или сигнатуры), не одного файла. Действующий факт — записанный до этого закрытия, статус `active` или `stale`, не в `_archive/`. Сценарий «Факт о другой процедуре того же модуля сохраняется».

### Remediation (auto-repair)

- alert: implementation_invariant G2
- target: design решение 1; spec бесспорных фактов; S1.2
- action: условие «эта заявка правила файл якоря» сохранить. Файл считается правленным, если он в списке шага 2b, в незакоммиченных правках этой заявки, либо назван в задачах или карте правок этой заявки. Сверку каждого факта без этого условия не вводить. Закрытие по-прежнему не проводит новое обследование кода сверх этой сверки.

### Remediation (auto-repair)

- alert: implementation_invariant G3
- target: design решение 3; spec карточки; S2.3; S2.4
- action: шаг команды карточка называет всегда: номер, этап, цель и имя будущей заявки. Сценарий «Открылся один шаг, а команда ведёт на другой». В S2.4 назвать команду `/opsx:explore` с именем серии и номером шага. Primary S2: других шагов, которые можно начинать, нет.

### Remediation (auto-repair)

- alert: implementation_invariant G8
- target: proposal Scope; S2.5; design решение 3
- action: в объём и S2.5 добавить `.cursor/rules/chat-output-budget.mdc` и `.cursor/rules/chat-output-budget-full.mdc`. Карточка одиночного закрытия шага серии в лимит одной строки не входит. Если в карточке есть команда разбора, строки базы знаний называют команду без второй строки «Дальше».

### Remediation (auto-repair)

- alert: implementation_invariant G10
- target: S1.3; S1.5; spec бесспорных фактов
- action: пропущенные факты с причиной записать в `debug.md` до переноса, в чат не выводить; состояние `Skipped N`. Заголовками называются факты шагов 5.5 и 5.5.b.

### Remediation (auto-repair)

- alert: premise-anchor-off-by-one
- target: design `## Решения verify`; debug ledger
- action: якорь «не обследует код» — `SKILL.md:258`; якорь проверки текста — `openspec-knowledge-add/SKILL.md:195`. Claim не менять.

## Источники

- `reports/quality-control-2026-12-24-3.md`
- `reports/design-challenge-2026-12-24-2.md`
- `reports/architecture-task-readiness-2026-12-24-2.md`
- `reports/verification-2026-12-24.md`
- alerts: `delta-rename-header-mismatch`, `undeclared-dependency`, `precedent-documented`
