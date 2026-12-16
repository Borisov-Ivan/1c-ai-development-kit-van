---
verify_mode: pre-apply
change: model-line-by-task
date: 2026-12-15
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: APPROVE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions: []
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-15T22:09:01+09:00"
    design.md: "2026-12-15T22:09:02+09:00"
    tasks.md: "2026-12-15T22:09:02+09:00"
    debug.md: "2026-12-15T22:11:19+09:00"
    specs/subagent-model-mapping/spec.md: "2026-12-15T22:09:02+09:00"
  last_challenge_at: "2026-12-15T22:05:20+09:00"
  artifact_hashes:
    proposal.md: c8dc8757391870fab474ef250073949f7c6d95d3b86b5c090e08b9fd6e66f42d
    proposal.md#why: 9ebe6ee0f52921808bba19fc288c2667c13856f91c6b4c6851f980044385b141
    design.md: 9c8123e3ddb428d9c7c1575198e304058fbce7d5173e085643433c357c37beab
    design.md#axis: 6cf2d1f1b879041f4179bbe1601df947317770d3f64a449786e0b3eeabfce163
    design.md#chosen-variant: 7b61629e80dbb9dce1874f5fb1edac6a8afe8852c07193bb0aa11bb98bd7e667
    tasks.md: 1cc5c2d352bc374fddce49cd1fc10f52d67b8bc3de3550d73b8af9a6877e0988
    tasks.md#normalized: 1cc5c2d352bc374fddce49cd1fc10f52d67b8bc3de3550d73b8af9a6877e0988
    tasks.md#slice:S1: 70bc5fac58270d5a956b7fd74f7149155a970aff3f96d2282fb0fa4062204833
    debug.md: 6f7fc7522ebee2b7f1ab52d8efe4aa23bf6a587a695640c862dcba50ad24b646
    debug.md#without-slice-gate: 6f7fc7522ebee2b7f1ab52d8efe4aa23bf6a587a695640c862dcba50ad24b646
    specs/subagent-model-mapping/spec.md: 05bad764332789d080551fb9f10197182687b711d415e734c03a197a45099650
  extend_fingerprints:
    "Extend — 2026-12-15": a697725e7ed695bb706aa652095871ec6b0fa6a156607cfea0bccbc9c3b9e639
    "Extend — 2026-12-15-2": f1d48e38fb98b0344c049c8158b298041c1d643c3056192a44f36aa5127b6564
  promise_unchanged: []
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/rules/vertical-slices.mdc: 28d39f0daead7bcdf0a6fe38de8ee9bd458898ba2fa2a92b425a92cc442c8d81
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
    .cursor/rules/model-selection.mdc: d8451104393400f1c7e379fc133c998e27ecda308ed5f805c52d9180ee82f7b2
  check_cache:
    hygiene-checkboxes: pass
    slice-gate-markers: pass
    user-task-contract: none
    external-contract-schema: no-section
    external-validity: pass
    scenario-coverage: reused-qc-3
    code-truth: no-symbols
    precedent-regression: precedent-documented
    loop-detection: pass
    problem-solution-trace: pass
    design-challenge: repaired-g6
    task-readiness: reused-no-new-trigger
    premise-reconciliation: no-premise
    simplicity-check: info
  invalidation_map:
    hygiene-checkboxes: first-report
    slice-gate-markers: first-report
    user-task-contract: first-report
    external-validity: first-report
    scenario-coverage: first-report
    code-truth: first-report
    precedent-regression: first-report
    loop-detection: first-report
    problem-solution-trace: first-report
    design-challenge: axis-changed-then-repaired
    task-readiness: task-text-changed-wording-only
---

## Резюме для разработчика

model-line-by-task — можно запускать apply. Обычная проверка кода названа лёгкой Gemini на среднем усилии; если этого имени нет в списке, вызов идёт на модель чата. Усиление поднимает проверку на повышенный Neon. Обычный разбор постановки берёт средний хвост старшей версии Opus, в том числе когда у той же версии есть более сильный хвост.

Правило назначения и три примера вызова проверки меняются вместе. Конфигурация 1С не меняется. Проверка заявки из нескольких частей остаётся на старшей модели Opus 5.

**Следующий шаг:** `/opsx:apply model-line-by-task`

В обзоре плана нет ссылки на договор или строку правила, почему не оставлен общий отбор старшей модели.

Полный отчёт: openspec/changes/model-line-by-task/reports/verification-2026-12-15.md

Носитель — `.cursor/rules/model-selection.mdc`: строка роли проверки, абзац под таблицей, строка «Ревью кода», оговорка отбора, самосверка, цепочка проверки, ячейка обычного разбора и абзац обычной цепочки. Примеры — три вызова в `.cursor/skills/1c-agent-patterns/reviewer.md`. Второй таблицы шагов нет. Файл ADR-0011 не правится: для обычного разбора без тяжёлого признака действуют ячейка правила и эта заявка.

## Что меняется в постановке

Меняется назначение обычной проверки и обычного разбора постановки. Обычная проверка вызывает `gemini-4-hydrogen` на среднем усилии (`gemini-4-hydrogen-medium`, если усилие входит в имя). Имени нет в списке — параметр модели не передаётся, линейка Neon не подставляется. Тяжёлый признак из строки обычного разбора или сумма добавленных и удалённых строк строго больше 500 по незакоммиченному дереву против `HEAD` поднимает проверку на `gemini-4-neon-high`. Ровно 500 остаётся обычной проверкой.

Обычный разбор без тяжёлого признака берёт старшую версию Opus, мажор 5, по сравнению чисел, хвост `medium`. Ранг усилия в эту ячейку не входит: `claude-opus-5-5-medium` передаётся, даже если в списке есть `claude-opus-5-5-xhigh`. Нет хвоста `medium` у версии, выигравшей сравнение чисел — вызов без отдельной модели.

Не меняются написание кода, обследование, трасса, упрощение и готовность задач без особого повода. Проверка нескольких частей остаётся на старшей модели семейства Opus, мажор 5 (ADR-0025). Общий ранг усилия для остальных потребителей слова «старшая» не переписывается.

## К сведению

В обзоре плана (`reports/architecture-new-2026-12-15.md`) обоснование, почему не оставлен общий отбор старшей модели, ссылается на номера строк без пути к файлу. На запуск реализации это не влияет.

Пока `gemini-4-hydrogen` нет в списке вызова, обычная проверка идёт на модель чата. Это уже записанный запас, не пробел постановки.

## Технический аудит (для движка OpenSpec)

### Layer 1 — Hygiene

`PASS`. Чекбоксы у задач есть, маркер конца среза один, секция режима формы есть (`form_mode: n/a`), задач на форму нет. Автоправок не было.

### Layer 2 — Internal coherence

`PASS`.

- Внешняя валидность: секции внешнего контракта нет, события из закрытого перечня нет. Обе секции `## Extend —` — `repair-from-verify`, не прямое указание заказчика. `external-contract-*` не ставится.
- Контроль среза: опора на `reports/quality-control-2026-12-15-3.md` (`OK`). Набор сценариев среза и текст Primary не менялись (`tasks.md#slice:S1` тот же). Дописка S1.6 не добавила заголовок сценария и не меняла обязательный пункт приёмки.
- User Task Contract: в S1.1–S1.9 запрещённых прогонов нет.
- Code-Truth: в артефактах нет имён процедур 1С. `openspec/project.md` в комплекте нет. `phantom-symbol` нет.
- Precedent: capability `subagent-model-mapping`, шесть архивов, бюджет не превышен. `ADDED` требования «Мэппинг ролей на актуальные модели» (2026-08-18) и «Бывшие сильные шаги архитектора идут на Opus» (2026-11-10) пересекаются с `MODIFIED`. Отмена «старшей Gemini» и максимального усилия обычного разбора записана в `## Blast Radius`. `precedent-documented` (INFO). ADR-0025 Load-bearing не отменяется, `Supersedes` нет. ADR-0011 не Load-bearing. `openspec/knowledge/_index.yaml` нет, `invariant-drift` нет.
- Маркеров ручной конфигурации в `tasks.md` нет.

### Layer 2.5 — Loop detection

`PASS`. `AcceptLoop(S1)` = 0. `PatchRounds(S1)` = 2 (две секции `## Extend —`). `acceptance_loop_max` = 3. `TopicReopen`: G1–G5 упомянуты в первой дописке и во второй не переоткрыты; G6 впервые во второй дописке, переоткрытий 0. Стоп «оставить текст или переписать срез» не сработал.

### Layer 3 — Problem-solution trace

`PASS`. Why покрыт требованием мэппинга. У каждого требования есть сценарии. У среза S1 есть S1.1–S1.9 и ровно один `S1.accept`. Маркеров implementation-leak в `THEN` нет. `comment_suffix` пуст. Часть сценариев названа в задачах, а не в строке связи среза; контроль среза засчитал покрытие, системного сиротства нет.

### Layer 4 — Independent challenge

Сырой вердикт `reports/design-challenge-2026-12-15-2.md`: `CHALLENGE`. G1–G5 закрыты текстом. Открыт был только G6: фраза «выиграла отбор» вместе с рангом `xhigh` выше `medium` не гарантировала хвост `medium`.

Классификатор: разрыв закрывается правкой постановки без смены выбранного пути. Равноправной пары путей нет. Это `implementation_invariant`, не вопрос заказчику.

Repair применён в том же прогоне (одна итерация): D4, требование «Мэппинг ролей на актуальные модели», S1.6, пункт 5 What Changes и критерий приёмки 4. Сравнение чисел выбирает версию, ранг усилия в ячейку обычного разбора не входит, хвост `medium` передаётся и рядом с `claude-opus-5-5-xhigh`. Повторный независимый разбор не назначался: наблюдаемый исход тот же, что уже был в сценарии и в контракте поведения. Открытого разрыва нет, поэтому в `layer_status` слой не блокирует apply (`APPROVE` как итог после дописки, не как сырой штамп файла разбора). `last_challenge_at` — время файла разбора.

### Layer 5 — Implementation readiness

`PASS`. Новый вызов не запускался: правка S1.6 — формулировка уже названной ячейки, без неизвестного перехвата, неподтверждённого вызова платформы и неизвестного контракта данных. Предыдущий `reports/architecture-task-readiness-2026-12-15-2.md` — готово, пробелов нет, критерий 7 без замечания об избыточности. Место S1.6 в текущем правиле по-прежнему одна ячейка таблицы шагов.

### Простота

`reports/architecture-new-2026-12-15.md`, режим `plan-review`: секция `## Simplicity Check` есть, два и больше варианта есть. «Why not simpler» ссылается на номера строк без `путь:строка`. Строка «к сведению» выше. В постановку не писалось.

## Источники

- `reports/design-challenge-2026-12-15-2.md` — сырой `CHALLENGE`, G6
- `reports/design-challenge-2026-12-15.md` — предыдущий разбор, G1–G5 закрыты текстом до этого прогона
- `reports/quality-control-2026-12-15-3.md` — контроль среза, опора
- `reports/architecture-task-readiness-2026-12-15-2.md` — готовность задач, опора
- `reports/architecture-new-2026-12-15.md` — обзор плана, замечание простоты

Алерты: `precedent-documented` (INFO). `architect-simplicity-missing` не ставится: секция есть, ссылка слабая.
