---
verify_mode: pre-apply
change: quality-gate-before-final-slice
date: 2026-12-31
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
  closure_rounds:
    - "круг 1: G2 и G3 закрыты текстом; G1 сужен до любой обычной фразы приёмки"
    - "круг 2: G1 закрыт текстом, включая «принято без проверки» и shortcut правила срезов"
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
    proposal.md: "2026-12-31T12:48:00"
    design.md: "2026-12-31T12:49:43"
    tasks.md: "2026-12-31T12:49:17"
    debug.md: "2026-12-31T12:50:01"
    specs/chat-surface-clarity/spec.md: "2026-12-31T12:48:00"
    specs/review-quality-disposition/spec.md: "2026-12-31T12:47:49"
  last_challenge_at: "2026-12-31T12:50:00+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: e2986e7a4e0ac4ee8d6034b5b426e498c24341d2c9cf1c22826c08b621d749e7
    design.md: ef093fbd429715469d7ca46da684264b8ad582506df4c18d4d12cfdad4c52509
    tasks.md: c6ffe08b48374578beb25e353a6a1a8764f624f0f52c99c5b4aae3b68313ac41
    debug.md: 760123383c09d59da094f929ad5a72ed72705923092f22b369089e8ce221158c
    debug.md#without-slice-gate: 5d2c04fb78e43c162f51b92704b887f1454e1607c10a8895dab8d04f11635bc5
    tasks.md#normalized: c6ffe08b48374578beb25e353a6a1a8764f624f0f52c99c5b4aae3b68313ac41
    specs/chat-surface-clarity/spec.md: 269e9d9b4e299778153e1eec031adb6a5131efaf88903895db81987e67f0d9cb
    specs/review-quality-disposition/spec.md: 2c6340caa8c9a551b44c074d6e2bdd58018eee4bcbfae59082a854d6c206dd81
    design.md#axis: 258dcec51c9537b5bb87e4d6594e08826882301bfa0fb09fdaf4012c475f5673
    design.md#open-question:Нет. Развилка «отложить на воротах» закрыта принятой постановкой: карточка не показывается.: f89dc87fce3d31ed67dcaaf057d91ea6082cf25c9e43e3d59eedeb0be9910556
    proposal.md#why: 83ba1cccfcd60db1fd9fd370418b9eec3b808f05daf7e5260064bb94ada4fa2c
    specs/chat-surface-clarity/spec.md#requirement:Last-slice acceptance offers prerelease or archive: 15feda729404b727e259643fdabf10b9c04316f16a5caa78000483ac10f332b0
    specs/chat-surface-clarity/spec.md#requirement:Приёмка без прогона остаётся видимой: 8c825a383d6070bb149bcb3d95770a7ac2577fba47fe22adc5a02f1f42ac10c4
    specs/chat-surface-clarity/spec.md#requirement:Сдача называет состав среза и основные тесты: 0a6edccb50085a6cb3749e96971e7151a80f942115953d718ac9b8264f34460a
    specs/review-quality-disposition/spec.md#requirement:Apply-reviewer does not run disposition AskQuestion: bed2af26aa16d377ee0577acc8184d12c848ccda57f0f48dbda8784deec6ea9b
    specs/review-quality-disposition/spec.md#requirement:Customer-visible guidance: 4de18d9afc9b8b14d6637dd313297ac7d0ae847fdd7803ce02d8863df5576d23
    specs/review-quality-disposition/spec.md#requirement:Unified disposition UX for ordinary and prerelease review: f4ff36f963c9709c9bfc472203080603be31a851b3eaa5a8e3fc609523ccad6a
    specs/review-quality-disposition/spec.md#requirement:Карточка финального теста после закрытия следов качества: 8f93759e43a9f36f74a625abc9c13e3b2c9b1c251fa7e87ee68cc2811f735bb2
    specs/review-quality-disposition/spec.md#requirement:Открытые замечания качества видны до архива: a2f75d02c0c7d982dd39afd814e810d36e47b510867b2d9bcebf4e495d907d1c
    specs/review-quality-disposition/spec.md#requirement:Проверка плана ловит предписанный слабый паттерн: 1a210a0d206e5fbd79e34f302e98ed7d55833a6b6b417284e45eb103dbf2e755
    tasks.md#slice:S1: f370785ee0590dc4b769ad6655ae7d38622df98343147ede46c75daad6c75eb1
    design.md#chosen-level: absent
    design.md#chosen-variant: absent
    design.md#verify-decisions: absent
  extend_fingerprints:
    extend-1: 0ea291ba349904117a9458f847f835726b3ffab12505b5748969f4e05476b747
    extend-2: e6640e5d049efa1f5b35ae35aac459c64748ad6a2030461565d15135e096b91f
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: d82ca20566e00b86b68cb005326f49df03ca40cbac772cc841144a4087fdcb33
    .cursor/rules/vertical-slices.mdc: 19b05307029d276ee308faf7198a1e81cce297ea8fb6d9ff460d87699b756eef
    .cursor/rules/openspec-specs-gate.mdc: 5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542
    .cursor/rules/code-truth-gate.mdc: d71a8ec116c6b8e0fc9efdc28b1dd4a722418b3fcb10542e8ed214014f556e5e
    .cursor/rules/precedent-regression-gate.mdc: 53a936a2eda09bc8b478777ae789ff8103d0c78e84f1df280179b6dfb0f9962b
    .cursor/rules/architect-gate.mdc: ead04d236f46e2e618beb32251ad29f3b6de0ae2bf1e63d3d6145218b0242ebe
  check_cache:
    quality-control@S1: reports/quality-control-2026-12-31-3.md OK recomputed
    design-challenge: reports/design-challenge-2026-12-31-3.md APPROVE
    task-readiness: not rerun; prior G-R1 G-R2 closed in plan text; no new task
  invalidation_map:
    design-challenge: auto-repair-rule-changed
    quality-control: scenario titles and Primary changed
    task-readiness: no new task requiring readiness
  changed_before_verify: []
---

## Резюме для разработчика

quality-gate-before-final-slice — можно запускать apply.

Перед сдачей последнего среза кит сам смотрит модули этой заявки. Обычную ошибку правит сразу. Спорный пункт спрашивает: оставить как задумано или исправить. Пока замечание открыто, карточку сдачи не печатает, и фразы «принято» или «принято без проверки» работу принятой не отмечают. Ответ «отложить» замечание открытым оставляет.

Подправил в постановке: приёмка последней сдачи не отмечается, пока замечание качества открыто, и ответ «отложить» это замечание не закрывает.

**Следующий шаг:** `/opsx:apply quality-gate-before-final-slice`

Полный отчёт: openspec/changes/quality-gate-before-final-slice/reports/verification-2026-12-31-2.md

План переносит выбор спорного качества к сдаче последнего среза. Обычная ошибка чинится сразу. «Как задумано» закрывает след. «Исправить» меняет модуль в том же ходе. Пока след открыт, фраза «принято», «принято без проверки», «срез принят» и «проверил, работает» приёмку финального теста не отмечают. Код конфигурации 1С не меняется.

## Что меняется в постановке

**Расширение / конфигурация:** правила кита, не `src/`.

**Точки изменения:**

- `.cursor/skills/openspec-apply-change/SKILL.md` — ворота до карточки финального теста и запрет отметить приёмку, пока след открыт.
- `.cursor/rules/vertical-slices.mdc` — тот же запрет для shortcut на финальном тесте.
- `.cursor/skills/review/SKILL.md` — тот же выбор; «отложить» и «исправить» до правки оставляют след открытым.
- `.cursor/skills/openspec-verify-change/SKILL.md` — предписанный слабый паттерн до кода.
- `.cursor/skills/openspec-archive-change/SKILL.md` — страховка, если след всё же открыт.
- `.cursor/docs/opsx-output-style.md` §5.2, `.cursor/docs/review-guide.md`, якорь в `.cursor/rules/1c-agent-delegation.mdc`, `ADR-0003`.

**Что НЕ меняется:** на задаче реализации выбор качества не спрашивается; архив сам замечание не закрывает; вопрос архива после принятия остаётся отдельным сообщением; промежуточная сдача из-за открытого следа не останавливается; лёгкий маршрут архива не отменяется.

**Связанные ADR / архив:** ADR-0003, ADR-0001, ADR-0021, ADR-0022, ADR-0014; архивы `2026-08-18-independent-review-disposition`, `2026-10-01-decision-evidence-reopen`, `2026-08-30-last-slice-review-or-archive`.

### К сведению

- Заявка вне серии: живых серий нет.
- Карточки проекта нет — для репозитория кита это штатно.
- Архивов с теми же требованиями больше десяти; сверка названных в постановке прецедентов есть, полный перебор остальных архивов не делался.
- В колонке сценариев таблицы среза не перечислен седьмой заголовок обязательного хода. Чеклист, матрица покрытия и задачи его уже содержат. На запуск это не влияет.
- Прежний отчёт этого дня `reports/verification-2026-12-31.md` фиксирует состояние до дописки и не переписывался.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы у задач есть, `<!-- slice-gate -->` есть, `phase-gate` нет, незакрытых ограждений в design/tasks нет, `form_mode: n/a`. После дописки маркеры те же.
- **Layer 2 (Internal Coherence):** PASS. Контроль среза S1 пересчитан: `reports/quality-control-2026-12-31-3.md` (OK, 61/61). Прежние `quality-control-2026-12-31.md` и `quality-control-2026-12-31-2.md` после смены названий сценариев и текста Primary не переиспользовались. User Task Contract: none. Code-truth: имён процедур 1С нет. External validity: реестра нет, событий из закрытого перечня нет. Precedent: `precedent-documented`; `precedent-audit-budget-exceeded` INFO. SUGGESTION колонки сценариев таблицы срезов старт не держит.
- **Layer 2.5 (Loop Detection):** PASS. Записей Slice Gate Decisions нет. TopicReopen и PatchRounds не сработали. Два круга дописки одного запуска, один источник темы G1.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями; у каждого Requirement есть Scenario; 61 заголовок сценария назван в матрице покрытия; у S1 есть S1.1–S1.17 и один S1.accept. Маркеров implementation-leak нет. `process-only-marker-suffix` нет.
- **Layer 4 (Independent Challenge):** APPROVE. Полный разбор: `reports/design-challenge-2026-12-31.md` (CHALLENGE → repair). Взгляды на изменённое: `reports/design-challenge-2026-12-31-2.md` (G1 сужен, G2 и G3 закрыты текстом), `reports/design-challenge-2026-12-31-3.md` (APPROVE, G1–G3 закрыты текстом). Trigger второго взгляда: `auto-repair-rule-changed`. Равноправной развилки нет. `last_challenge_at` обновлён.
- **Layer 5 (Implementation Readiness):** PASS. Новый вызов не запускался: новых номеров задач нет, неизвестного перехвата, неподтверждённого API и неизвестной сигнатуры нет. Прежние G-R1 и G-R2 из `reports/architecture-task-readiness-2026-12-31.md` закрыты тем же текстом, что G2 и G1. Ручной конфигурации нет.

### Каскад дельты

- **verify_depth:** full.
- **recomputed:** quality-control@S1 — сменились названия сценариев и текст Primary; design-challenge — полный разбор, затем два взгляда на изменённые узлы.
- **reused:** task-readiness не перезапускался; новый отчёт готовности не создавался.
- **escalated:** design-challenge — first-axis, затем auto-repair-rule-changed; quality-control — инвалидация Primary и заголовков; task-readiness — не запускался повторно.

Строка взглядов: полный разбор — `reports/design-challenge-2026-12-31.md`; взгляды — `reports/design-challenge-2026-12-31-2.md` и `reports/design-challenge-2026-12-31-3.md` на узлы приёмки без карточки, статуса «отложить» и осмотра модулей. Подтверждающего полного разбора не было.

Пары «было → стало» по правилам, которые дописка меняла:

- Приёмка финального теста: было «карточка не печатается, фраза „принято“ может отметить срез»; стало «пока след открыт, любая обычная фраза без карточки, включая „принято без проверки“, приёмку не отмечает».
- «Отложить»: было «после любой пометки строка не открыта»; стало «„отложить“ оставляет статус открыто».
- Осмотр: было «ворота могут прочитать только след»; стало «тот же осмотр модулей заявки, что ревью без аргументов».

### Авто-исправлено (Layer 1)

mechanical-замечаний не обнаружено. Дописка — Repair Loop, не гигиена.

### Развёрнутые карточки развилок

Развилки нет. G1, G2, G3 — implementation_invariant, закрыты текстом.

### Premise conflicts

Секции в отчётах разбора нет. Журнала решений нет.

## Источники

- reports/quality-control-2026-12-31-3.md
- reports/design-challenge-2026-12-31.md
- reports/design-challenge-2026-12-31-2.md
- reports/design-challenge-2026-12-31-3.md
- reports/architecture-task-readiness-2026-12-31.md
- reports/verification-2026-12-31.md
- Алерты: precedent-documented, precedent-audit-budget-exceeded, design-slices-table-stale SUGGESTION
