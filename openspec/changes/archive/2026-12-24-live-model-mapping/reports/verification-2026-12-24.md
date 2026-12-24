---
verify_mode: pre-apply
change: live-model-mapping
date: 2026-12-24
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
  repair_attempt: 1
  accepted_tasks: []
  closed_decisions:
    - id: ask-while-fallback
      summary: "если основной модели нет, а запас есть, просьба включить основную печатается сразу, вызов идёт на запас"
      closed_at: "2026-12-24"
      source: verify-user-answer
      premise: none
    - id: do-not-wait
      summary: "после просьбы ответ не ожидается, вызов продолжается сразу"
      closed_at: "2026-12-24"
      source: verify-user-answer
      premise: none
    - id: ask-once
      summary: "одна недостающая модель просится один раз за чат, дальше короткая строка"
      closed_at: "2026-12-24"
      source: verify-user-answer
      premise: none
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-24T11:23:46"
    design.md: "2026-12-24T11:24:08"
    tasks.md: "2026-12-24T11:24:48"
    specs/subagent-model-mapping/spec.md: "2026-12-24T11:24:08"
  last_challenge_at: "2026-12-24T11:22:00+09:00"
  artifact_hashes:
    proposal.md: 2a858a5508dabc21760610fddf3da263ff5b2fc51600c4398f5273d6b9f31c72
    design.md: 03535047663d319b843f27ef6aef285e09c83ab446039209c5a5d0b10e0e4448
    tasks.md: cec5dfa9b1c2a9aa8c345f9a212213d41d9a8da8121154e55e1dbe2e9d1e6671
    tasks.md#normalized: cec5dfa9b1c2a9aa8c345f9a212213d41d9a8da8121154e55e1dbe2e9d1e6671
    debug.md: f2e652180b2c7945eddfa382f3eaf062fbc8bad658ddffa45794d364f13facca
    debug.md#without-slice-gate: f2e652180b2c7945eddfa382f3eaf062fbc8bad658ddffa45794d364f13facca
    specs/subagent-model-mapping/spec.md: a4343a3b434c2e7da94e891e99eee56b4ac397aee303c1103c69f3a732ddfb3f
    design.md#axis: 9988cd0b3c4d00be4b4bf7e72acabeffdf391549bc8b111bceb999f9e2f9efdf
    design.md#chosen-variant: 813f670c4cf8da2a5180acd7ddcec4b5b1b49a85e256f94ab7b7c68770271e1d
    proposal.md#why: 3652fe59c19eda6097ff2e50d0a430f292bedd68ebba3a4627002a791b90678e
    specs/subagent-model-mapping/spec.md#requirement:Мэппинг ролей на актуальные модели: d2c06e897631bb0fd65095383a057dd3665947d52e07d87329c71df6757369c6
    specs/subagent-model-mapping/spec.md#requirement:Самосверка enum перед вызовом с model=: d8b59d40497b578936d1ac94fdd73f549d7a9e9a5ba44ede2557176f79def5c8
    specs/subagent-model-mapping/spec.md#requirement:Цепочка вызова читается из строки роли: b26c32eb3927a49f4fceea1a30edb51590418aea3df0ad1a430af19713f8f751
    specs/subagent-model-mapping/spec.md#requirement:Двухшаговая цепочка вызова: 0714aff92033a6d7fc19fa44a97691553c37c87f9338972e497acc8249f3ed6b
    tasks.md#slice:S1: fa850ed0f31513461ebc3b1f3e8004e7c108b55ab3128e6cd87fc625bd677e9a
  extend_fingerprints:
    "Extend — 2026-12-24": e3285853e3489626abbc85c2ed967f95f57e3de007b3c700ff1d533cd9b46a85
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints:
    ask-while-fallback: 8b4bcb0fcc1b467a8a6b79228460f24664985134332648e85a050a2fc595d6d9
    do-not-wait: c5882bab707a30f45c91486bbe9cfed96184c424eee8c6908aec8ef4ad54fc93
    ask-once: 5a523973872f63144063f1e8992f7b02a91d196714637094ddf39d9b219bd7b6
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: a8a498d10443443c40111993dbc98e83382040c697a0c26f6d8fd49777aefa43
    .cursor/rules/vertical-slices.mdc: 8d8f9f6945048f8579dbe097a7020ea8b3e98ef0c432408aaca0e5d09d26d031
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: 19b9f1c668af710008cd32306ebac8aa4bbe22f36183bfb24f2ff147039cc0f9
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
  check_cache: {}
  invalidation_map:
    design-challenge: "первый проход; после ремонта повторный полный разбор не запускался: темы G1–G7 закрыты текстом при том же правиле"
---

## Резюме для разработчика

live-model-mapping — можно запускать apply.

Обычная проверка кода будет брать Gemini 3.1 Pro из текущего списка этой сессии. Если этого имени нет, проверка идёт на Hydrogen среднего усилия и один раз за чат просит включить 3.1 Pro. Упрощение передаёт Composer только если имя есть в списке.

Подправил в постановке: дописал, откуда читать список, текст просьбы и строку, которая иначе спорила бы с запасом.

**Следующий шаг:** `/opsx:apply live-model-mapping`

Модель, включённая посреди уже открытого чата, может появиться только в новом чате. Composer на этой сборке может отсутствовать: тогда упрощение идёт на модели чата.

Полный отчёт: openspec/changes/live-model-mapping/reports/verification-2026-12-24.md

Правило назначения ещё не менялось. План говорит, где искать список моделей этой сессии, какой текст печатать, когда основной модели нет, и что запас Hydrogen выбирается до вызова.

## Что меняется в постановке

**Расширение / конфигурация:** конфигурация 1С не меняется. Меняется правило назначения моделей kit.

**Точки изменения:**

- `.cursor/rules/model-selection.mdc` — обычная проверка целится в `gemini-3.1-pro`, запас — Hydrogen на среднем усилии; список читается там, где сборка выдала его этой сессии; просьба включить модель занимает одну строку.
- `.cursor/rules/tool-name-guard.mdc` — слаг считается перед каждым вызовом, свой список файл не заводит.
- `.cursor/skills/1c-agent-patterns/simplifier.md` — пример больше не держит литерал Composer.
- `.cursor/skills/1c-agent-patterns/reviewer.md` — примеры уже ссылаются на строку роли; правка только если найден литерал слага.

**Что НЕ меняется:** написание кода, обследование и трасса без отдельной модели. Усиление проверки остаётся на `gemini-4-neon-high` по прежнему признаку или порогу больше 500 строк. Проверка нескольких срезов остаётся на старшей Opus 5. Раскладка срезов и задач остаётся на модели чата. Семейство Fable не назначается.

**Связанные ADR / архив:** ADR-0025 и ADR-0032 не отменяются. Осознанная смена обычной цели с Hydrogen на 3.1 Pro и просьба включить модель записаны в `design.md` § Blast Radius. Источники: архивы `2026-12-16-model-line-by-task`, `2026-10-15-verify-model-bands`, `2026-11-10-drop-fable-escalation`.

### Подправил в постановке

- Дописал, что список моделей этой сессии читается и в описании вызова, и в начальном сообщении чата.
- Добавил в план строку «Ревью кода» и порядок: если 3.1 Pro нет, а Hydrogen есть, сначала просьба, затем вызов на запас.
- Записал образцы просьбы и правило: если реплика хода уже занята, просьба встаёт в ту же строку.
- Убрал из плана иллюстрацию версии 5.5 в ячейке обычного разбора.
- Записал, почему обычная цель — 3.1 Pro: так выбрал заказчик, пока имя есть в списке.
- Добавил в Blast Radius замену правила «пример всегда показывает модель роли».

### К сведению

- Маркеров ручной конфигурации в задачах нет.
- Можно ли включить Composer на этой сборке, в постановке не подтверждено. Просьба всё равно печатается один раз.
- Модель, включённая посреди чата, может не появиться в списке до нового чата. Это допущение средней уверенности.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы, `<!-- slice-gate -->`, закрытые ограждения на месте. Автоправок не было.
- **Layer 2 (Internal Coherence):** PASS. Опора на прошлый контроль среза S1: взят `reports/quality-control-2026-12-24.md` (OK). Набор заголовков Scenario и нормализованный Primary не менялись. Внешняя валидность: записей с `authority` и `external_contract_id` нет, реестра нет, PASS без шума. User Task Contract: нарушений нет. Code-truth: якорей процедур BSL нет, `openspec/project.md` нет. Precedent: MODIFIED закрыт `## Blast Radius`, INFO `precedent-documented`. ADR-0025 и ADR-0032 Load-Bearing не отменяются, Supersedes нет. Load-bearing ADR bypass не сработал. Индекса KB нет.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. У каждого требования есть Scenario. Все 26 уникальных заголовков Scenario названы в `design.md` § Slices. Implementation-leak в THEN не найден. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** APPROVE после ремонта. Первый отчёт `reports/design-challenge-2026-12-24.md` вернул CHALLENGE, G1–G7. Classifier: `implementation_invariant`, развилки для заказчика нет, `reopen-blocked` не эскалировался. Темы закрыты текстом в `## Extend — 2026-12-24`. Второй полный разбор не запускался: ремонт уточнил уже названные темы при том же правиле. Trigger первого запуска: первый verify и конфликт с архивным контрактом. Модель вызова: `claude-opus-5-6-xhigh`.
- **Layer 5 (Implementation Readiness):** PASS. Триггер не сработал: нет неизвестного перехвата, ручной настройки, неизвестной сигнатуры и новой связи модулей. Вызов не запускался.

### Каскад дельты

- **verify_depth:** full на первом проходе; после ремонта повторный полный design-challenge не назначался.
- **recomputed:** hygiene-checkboxes, slice-gate-markers, user-task-contract, external-validity, scenario-coverage, code-truth, precedent-regression, loop-detection, problem-solution-trace, premise-reconciliation.
- **reused:** scenario-coverage QC среза S1 — `reports/quality-control-2026-12-24.md`.
- **escalated:** design-challenge один раз; task-readiness не запускался.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Нет. G1–G7 закрыты ремонтом, в чат не выносились.

## Источники

- `openspec/changes/live-model-mapping/reports/quality-control-2026-12-24.md` — OK, опора
- `openspec/changes/live-model-mapping/reports/design-challenge-2026-12-24.md` — CHALLENGE, затем закрыт текстом
- Коды: `precedent-documented` INFO; `implementation_invariant` G1–G7 accepted
