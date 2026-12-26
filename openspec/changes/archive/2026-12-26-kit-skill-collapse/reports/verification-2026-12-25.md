---
verify_mode: pre-apply
change: kit-skill-collapse
date: 2026-12-25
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
  closed_decisions: []
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-25T12:14:36"
    design.md: "2026-12-25T12:28:37"
    tasks.md: "2026-12-25T12:28:43"
    specs/rules-hygiene/spec.md: "2026-12-25T12:15:57"
    specs/change-series-roadmap/spec.md: "2026-12-25T12:15:56"
    specs/kit-protocol-coherence/spec.md: "2026-12-25T12:15:55"
  last_challenge_at: "2026-12-25T12:45:00"
  artifact_hashes:
    proposal.md: "a9f3ef4ae7d73ed78c9caf5af1c07f94d1306af2c597ec0d6ce4efba440d1600"
    design.md: "eb24d99d0fb63200e87d9b1b2113a8dcbbb81c9af39fdf58e025296ef5881d31"
    tasks.md: "3fae94b7a2e193cccf91f8256125e4b76a0df9cf6b5f1dfc2e3721c91edc5138"
    tasks.md#normalized: "3fae94b7a2e193cccf91f8256125e4b76a0df9cf6b5f1dfc2e3721c91edc5138"
    design.md#axis: "cb6f551d230799f27cedb8de3eb5d56fbb3b7e1bbb5abcbc261f2db56b177b2e"
    design.md#chosen-variant: "289f269a054493a599843e24ef895ec66c2ad7a2c92f666ffb184dc23705179e"
    proposal.md#why: "1296d131f83785fbd9a84db2112fb1ef9daa4cfc0f4b5fad3add48c117ffeef2"
    specs/rules-hygiene/spec.md: "d8f19c3daee2638dc4f0f71b7be15b54268b47a50edefd5320f85aa51a36bdd5"
    specs/change-series-roadmap/spec.md: "84d7bcd7ca2d36b49c42937856e2723c78a73bf0dae662ba01d30dd9c4368043"
    specs/kit-protocol-coherence/spec.md: "92f052c343ad7b474995b198f402956484ec06aab9fe404a903cd1c15dd0f4fc"
  series_fingerprint:
    series: kit-coherence
    node: 2
    name: kit-skill-collapse
    dependencies: [1]
    dependency_closed: {1: true}
    manual_exception: none
    duplicate_nodes: []
  external_contract_digest: "none"
  decision_fingerprints: {}
  rules_versions: {}
  check_cache: {}
  invalidation_map:
    hygiene-checkboxes: first-verify
    slice-gate-markers: first-verify
    user-task-contract: first-verify
    external-validity: first-verify
    scenario-coverage: first-verify
    code-truth: first-verify
    precedent-regression: first-verify
    loop-detection: first-verify
    problem-solution-trace: first-verify
    design-challenge: first-axis
  extend_fingerprints: {}
  promise_unchanged: []
---

## Резюме для разработчика

kit-skill-collapse — до старта постановку нужно дописать: копии следующего шага закрыты не все, а продолжение заявки с требованиями без списка задач не говорит, куда девается найденная причина.

**Следующий шаг:** дописка идёт внутри этой проверки, отдельного ответа не нужно.

План оставляет одного хозяина на стык и заменяет копии ссылкой. Независимый разбор подход не меняет. Не хватает края «требования есть, задач нет», полного перечня копий и правила, что просмотр суммы не пишет и вопрос о границе не задаёт.

## Что доработать в постановке

### Рекомендации

- **Находка до списка задач:** до создания задач сверить причину с уже записанными требованиями и решением; если её там нет — сначала внести, затем создавать задачи. Задача на навык создания.
- **Копии следующего шага:** навык дописывания, секция захвата в исследовании, строка обзора маршрута. Пошаговый разбор кода границей: он не выбирает следующий шаг открытой заявки.
- **Повтор приёмки:** не вторая редакция уже действующего требования. Ссылка на уже записанное правило. Отличительный признак второго среза — просмотр не переписывает снимок и не спрашивает границу.
- **Чужой дефект:** признак, которого сейчас нет — в разборе не про подпись нет вопроса про число адресов.
- **Мелкие правки текста:** имя учебного файла в решении 9; сценарий про суммы — рядом с просмотром, не в расчёте статусов серии.

Равноправной развилки нет. Все пункты закрываются текстом внутри выбранного подхода.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Меняются тексты комплекта.

**Точки изменения:** навыки исследования, создания, проверки, разработки, просмотра, дописывания и закрытия; стиль вывода; короткий и полный бюджет чата; постоянный протокол сессии; индекс комплекта.

**Что НЕ меняется:** хозяева цикла, глубины и старта; команда создания только рядом с блоком; напоминание без отчёта раз за диалог; вопрос закрытия без отчёта; повтор приёмки тем же полным сообщением; файл журнала агентов на диске; поставка, паспорт и словари.

**Связанные ADR / KB / архив:** ADR-0017, ADR-0021, ADR-0022, ADR-0026, ADR-0042, ADR-0043, ADR-0044, ADR-0033…ADR-0038. Индекса знаний нет.

### К сведению

- Постоянный контекст сейчас около 26 КБ при потолке 34 КБ.
- Архивных каталогов по тем же группам требований больше десяти; явной отмены прежнего договора нет, в решении есть таблица последствий.
- Готовность задач отдельным разбором не запускалась: неизвестных перехватов, ручной настройки метаданных и неподтверждённого вызова платформы в задачах нет.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и три маркера среза на месте. `form_mode: n/a`. Несбалансированных ограждений в `design.md` и `tasks.md` нет.
- **Layer 2 (Internal Coherence):** WARNING. QC: `reports/quality-control-2026-12-25-2.md`. Критерии 8b, 10, 11 — OK. WARNING `slice-completeness` (W1) и необъявленные зависимости внутри второго среза (W2). External validity: секции нет, событий из закрытого перечня нет — PASS. User Task Contract pre-check: none. Code-truth: имён процедур 1С нет, `openspec/project.md` нет. Precedent: дельта только ADDED, пары ADDED→MODIFIED/REMOVED нет; Blast Radius заполнен; Supersedes нет; `_index.yaml` нет. Бюджет архивов > 10 — INFO `precedent-audit-budget-exceeded`. Серия `kit-coherence` узел 2, зависимость 1 закрыта (`2026-12-25-kit-route-owner`), старт серии не запрещён.
- **Layer 2.5 (Loop Detection):** PASS. `debug.md` нет. TopicReopen 0, PatchRounds 0.
- **Layer 3 (Problem-Solution Trace):** PASS. У каждого требования есть сценарий, сценарии названы в срезах, у среза есть рабочие задачи и одна приёмка. Implementation-leak в THEN нет. `comment_suffix` пуст.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт: `reports/design-challenge-2026-12-25.md`. Trigger: first-axis. Post-challenge classifier: G1–G6 `implementation_invariant`, равноправной развилки нет → Repair Loop. G7–G8 правка текста, старт не держат.
- **Layer 5 (Implementation Readiness):** PASS. Триггер рискованных задач не сработал, вызов не запускался. Ручных маркеров конфигуратора нет.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** все контроли — первый прогон, кэша нет.
- **reused:** none.
- **escalated:** quality-control и design-challenge. task-readiness не запускался.

### Авто-исправлено (Layer 1)

не применялось

### Развёрнутые карточки развилок

Classifier: repair, не decision. Открытые темы G1–G8 уходят в internal repair-from-verify, attempt 1.

## Источники

- `reports/quality-control-2026-12-25-2.md`
- `reports/design-challenge-2026-12-25.md`
- Алерты: `slice-completeness`, `implementation_invariant` G1–G8, `precedent-audit-budget-exceeded`, `precedent-documented`
