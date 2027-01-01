---
verify_mode: pre-apply
change: quality-gate-before-final-slice
date: 2026-12-31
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
  closure_rounds: []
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
    proposal.md: "2026-12-31T12:14:05+09:00"
    design.md: "2026-12-31T12:16:33+09:00"
    tasks.md: "2026-12-31T12:17:40+09:00"
    specs/review-quality-disposition/spec.md: "2026-12-31T12:14:05+09:00"
    specs/chat-surface-clarity/spec.md: "2026-12-31T12:10:03+09:00"
  last_challenge_at: "2026-12-31T12:30:00+09:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: "2e85b64307937be184a102305094916a067d835d3e2284f40db5ab846d4bc123"
    design.md: "4a8face12480cca6faf46bcf8c2918f72cbb6afdc4c5f1dbf256576019ebcabc"
    tasks.md: "23f8e8536ea10c0c1d9b256ca5c9472cf8b356881b027f79e6e93a2c5081927d"
    debug.md: "33c99a0283c9bd1a592d3cb393dd8fd69bff5e08b9c434aebc7f896fa00523f5"
    debug.md#without-slice-gate: "54112a7e5f2006a9f924cc4b97ca7c1872f16c7447434770d4dc47e04594e04e"
    tasks.md#normalized: "23f8e8536ea10c0c1d9b256ca5c9472cf8b356881b027f79e6e93a2c5081927d"
    specs/chat-surface-clarity/spec.md: "f7fbb68459df427c206858515c68bdd331cb62ced0792ee520dd1473f2cf746c"
    specs/review-quality-disposition/spec.md: "2fda5f7f1cc6128bbfebd2f61767f257308d4d1c861ae1743a919be8e1daf152"
    design.md#axis: "429d070ba5749d84eebe8278e0880258537ff2e05f82d610bdbc3e3fdf929c57"
    design.md#chosen-variant: absent
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
    proposal.md#why: "83ba1cccfcd60db1fd9fd370418b9eec3b808f05daf7e5260064bb94ada4fa2c"
    tasks.md#slice:S1: "9fbe6c5aa9b4c297c493a23f86d83dbd2d7a56f57250f04b5ba763474b4c95d6"
    "specs/chat-surface-clarity/spec.md#requirement:Last-slice acceptance offers prerelease or archive": "15feda729404b727e259643fdabf10b9c04316f16a5caa78000483ac10f332b0"
    "specs/chat-surface-clarity/spec.md#requirement:Сдача называет состав среза и основные тесты": "202a20b79d1cd533288708f11735ff79e7ca59808e4dd80d980d7f0e31a9e3fb"
    "specs/review-quality-disposition/spec.md#requirement:Unified disposition UX for ordinary and prerelease review": "7386bec9518328ce50c301571a53751a7dd5a03697c483aaefc5b49160f32458"
    "specs/review-quality-disposition/spec.md#requirement:Карточка финального теста после закрытия следов качества": "137ca43af2c89e47aaa6ca7e1df1860ed9160d1462a846431179d9f0175830a7"
    "specs/review-quality-disposition/spec.md#requirement:Проверка плана ловит предписанный слабый паттерн": "1a210a0d206e5fbd79e34f302e98ed7d55833a6b6b417284e45eb103dbf2e755"
    "specs/review-quality-disposition/spec.md#requirement:Customer-visible guidance": "4de18d9afc9b8b14d6637dd313297ac7d0ae847fdd7803ce02d8863df5576d23"
    "specs/review-quality-disposition/spec.md#requirement:Открытые замечания качества видны до архива": "a2f75d02c0c7d982dd39afd814e810d36e47b510867b2d9bcebf4e495d907d1c"
    "specs/review-quality-disposition/spec.md#requirement:Apply-reviewer does not run disposition AskQuestion": "bed2af26aa16d377ee0577acc8184d12c848ccda57f0f48dbda8784deec6ea9b"
    "design.md#open-question:Нет. Развилка «отложить на воротах» закрыта принятой постановкой: карточка не показывается.": "f89dc87fce3d31ed67dcaaf057d91ea6082cf25c9e43e3d59eedeb0be9910556"
  extend_fingerprints: {}
  promise_unchanged: []
  series_fingerprint: {}
  external_contract_digest: "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
  decision_fingerprints: {}
  rules_versions:
    .cursor/skills/openspec-verify-change/SKILL.md: "d82ca20566e00b86b68cb005326f49df03ca40cbac772cc841144a4087fdcb33"
    .cursor/rules/vertical-slices.mdc: "19b05307029d276ee308faf7198a1e81cce297ea8fb6d9ff460d87699b756eef"
    .cursor/rules/openspec-specs-gate.mdc: "5a041b4e756f1a85afef03dfdbd1191ef6af8da11a34ebf848084b7a6518f542"
    .cursor/rules/code-truth-gate.mdc: "d71a8ec116c6b8e0fc9efdc28b1dd4a722418b3fcb10542e8ed214014f556e5e"
    .cursor/rules/precedent-regression-gate.mdc: "53a936a2eda09bc8b478777ae789ff8103d0c78e84f1df280179b6dfb0f9962b"
    .cursor/rules/architect-gate.mdc: "ead04d236f46e2e618beb32251ad29f3b6de0ae2bf1e63d3d6145218b0242ebe"
  check_cache:
    quality-control@S1: reports/quality-control-2026-12-31.md OK reused
    design-challenge: reports/design-challenge-2026-12-31.md CHALLENGE
    task-readiness: reports/architecture-task-readiness-2026-12-31.md FAIL
  invalidation_map:
    design-challenge: first-axis
    quality-control: reused prior OK same scenarios and Primary
    task-readiness: new-cross-module
  changed_before_verify: []
---

## Резюме для разработчика

quality-gate-before-final-slice — до старта нужны две нормы в постановке: приёмка финального теста обычной фразой при открытом следе и статус следа после «отложить».

Подход не меняется: ворота до карточки финального теста, тот же выбор, что отдельное ревью. Этот файл — состояние до дописки. Итог запуска — в следующем отчёте этого дня.

**Следующий шаг:** дописать нормы в постановке и проверить изменённые места.

План переносит выбор спорного качества к сдаче последнего среза. Обычная ошибка чинится сразу. «Как задумано» закрывает след. «Исправить» меняет модуль в том же ходе и не открывает карточку, пока модуль прежний. Код конфигурации 1С не меняется.

## Что доработать в постановке

### Рекомендации

- **Приёмка без карточки:** пока след открыт, фраза «принято» не должна отмечать приёмку финального теста. Сейчас живой навык реализации это делает и затем показывает развилку архива.
- **Отложить:** ответ «отложить» на воротах и на отдельном ревью оставляет след открытым. Сейчас живой шаг выбора после любой пометки снимает открытость.
- **Осмотр:** ворота смотрят модули заявки тем же осмотром, что ревью, а не только уже записанный след.

## Что меняется в постановке

**Расширение / конфигурация:** правила кита, не `src/`.

**Точки изменения:**

- `.cursor/skills/openspec-apply-change/SKILL.md` — ворота до карточки финального теста.
- `.cursor/skills/review/SKILL.md` — тот же выбор; «исправить» правит модуль в том же ходе.
- `.cursor/skills/openspec-verify-change/SKILL.md` — предписанный слабый паттерн до кода.
- `.cursor/skills/openspec-archive-change/SKILL.md` — страховка, если след всё же открыт.
- `.cursor/docs/opsx-output-style.md` §5.2, `.cursor/docs/review-guide.md`, якорь в `.cursor/rules/1c-agent-delegation.mdc`, `ADR-0003`.

**Что НЕ меняется:** на задаче реализации выбор качества не спрашивается; архив сам замечание не закрывает; вопрос архива после принятия остаётся отдельным сообщением; лёгкий маршрут архива не отменяется.

**Связанные ADR / архив:** ADR-0003, ADR-0001, ADR-0021, ADR-0022, ADR-0014; архивы `2026-08-18-independent-review-disposition`, `2026-10-01-decision-evidence-reopen`, `2026-08-30-last-slice-review-or-archive`.

### К сведению

- Заявка вне серии: живых серий нет, каталог `openspec/roadmaps/archive/` в поиск не входит.
- Карточки проекта нет — для репозитория кита это штатно.
- Архивов с теми же требованиями больше десяти; сверка названных в постановке прецедентов есть, полный перебор остальных архивов не делался.
- Пустой `comment_suffix` при `marker_style: minimal` допустим.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы у задач есть, `<!-- slice-gate -->` есть, `phase-gate` нет, незакрытых ограждений в design/tasks нет, `form_mode: n/a`.
- **Layer 2 (Internal Coherence):** PASS. Опора на прошлый контроль среза S1: взят `reports/quality-control-2026-12-31.md` (OK), новый полный контроль с нуля не создавался. Названия 53 сценариев и текст Primary на входе контроля совпали. User Task Contract pre-check: none. Code-truth: имён процедур 1С нет, путей карточки нет. External validity: реестра нет, событий из закрытого перечня нет. Precedent: `precedent-documented` (Blast Radius есть, семантика расширяет архив, не отменяет молча); `precedent-audit-budget-exceeded` INFO (каталогов capability больше 10).
- **Layer 2.5 (Loop Detection):** PASS. Записей Slice Gate Decisions и Extend нет. TopicReopen и PatchRounds не сработали.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями; у каждого Requirement есть Scenario; сценарии названы в ## Slices; у S1 есть S1.1–S1.17 и один S1.accept. Маркеров implementation-leak из списка наблюдаемости нет. `process-only-marker-suffix` нет: suffix пуст, стиль minimal.
- **Layer 4 (Independent Challenge):** CHALLENGE; отчёт `reports/design-challenge-2026-12-31.md`; trigger: first-axis и риск прецедента. Классификатор: G1, G2, G3 — implementation_invariant, не развилка. Repair Loop в том же запуске. `last_challenge_at` обновлён.
- **Layer 5 (Implementation Readiness):** FAIL; отчёт `reports/architecture-task-readiness-2026-12-31.md`; trigger: new-cross-module. G-R1 и G-R2 — те же G2 и G1. Критерий 7 OK, не SUBOPTIMAL.

### Каскад дельты

- **verify_depth:** full (первая проверка, отчёта verification раньше не было).
- **recomputed:** design-challenge@full — first-axis; task-readiness@S1 — new-cross-module.
- **reused:** quality-control@S1 — прошлый OK, те же 53 названия сценариев, тот же Primary.
- **escalated:** design-challenge — первый проход; task-readiness — новая связь навыков; QC не запускался.

Список «изменилось до проверки»: пусто. Узлы, дописанные китом: ещё нет (этот файл до дописки).

### Авто-исправлено (Layer 1)

mechanical-замечаний не обнаружено.

### Развёрнутые карточки развилок

Развилки нет. G1/G2/G3 — дописка выбранного подхода.

### Premise conflicts

Секции в отчётах разбора и готовности нет. Журнала решений нет.

## Источники

- reports/quality-control-2026-12-31.md
- reports/design-challenge-2026-12-31.md
- reports/architecture-task-readiness-2026-12-31.md
- Алерты: precedent-documented, precedent-audit-budget-exceeded, implementation_invariant G1 G2 G3, manual-config markers none
