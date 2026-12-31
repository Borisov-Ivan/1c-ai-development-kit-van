---
verify_mode: pre-apply
change: kit-skill-read-limit
date: 2026-12-31
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: WARNING
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: WARNING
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
    proposal.md: "2026-12-31T11:46:10"
    design.md: "2026-12-31T12:08:06"
    tasks.md: "2026-12-31T12:13:23"
    specs/command-skill-read/spec.md: "2026-12-31T11:52:51"
    specs/kit-protocol-coherence/spec.md: "2026-12-31T11:50:36"
  last_challenge_at: "2026-12-31T12:33:00"
  snapshot_recipe: 1
  artifact_hashes:
    proposal.md: "f1872aaf1c3ac612e4a7bc7d221bf670536abc2e9328ad76f5da52ed24c47a79"
    design.md: "0c97def54ca4bd76b4874b7e7e2287de4dd2fe16e33ac9b820b493406d51ac56"
    tasks.md: "8b2aed260c9a864ee11f3b1ef05400e78acf2ede65911751e313b4cf28034550"
    tasks.md#normalized: "8b2aed260c9a864ee11f3b1ef05400e78acf2ede65911751e313b4cf28034550"
    specs/command-skill-read/spec.md: "07de38fbdf3095a00a9772daadd2d759dedd11d2880d17b80fe57885816954f8"
    specs/kit-protocol-coherence/spec.md: "f06374b9a6d327f80f5c84f89efdb4067ca86393d0327a49b996e7a33a57e415"
    design.md#axis: "5461a916b34c64239305b19a5676f316e9187ff3f0a3eb0a0c36dce2efc26072"
    design.md#chosen-variant: "c32b906218339b7c4f341a006a43d1d479c92d30e47028ec972f7afb80d6c026"
    design.md#chosen-level: absent
    design.md#verify-decisions: absent
    "specs/command-skill-read/spec.md#requirement:Протокол команды читается одним вызовом": "dc91aaffccd0f8a75f462ef5cee8cb3e627f8180945f88e7de66a69b3350796b"
    "specs/command-skill-read/spec.md#requirement:Глубина и закрытие списка читаются вместе с шагами": "7c81201936c62ac9c2650740bb4b15094976fc2a065a58d88d627266b6b93273"
    "specs/command-skill-read/spec.md#requirement:Пустой отказ дочитывает тело протокола": "fdb33a132d2441edc3b203d4af0c7cc843ba6fcab313a364ebdd2fe33e5a63da"
    "specs/kit-protocol-coherence/spec.md#requirement:Хозяин правила читается без внутренних пересказов": "82f9c44c4f37e17dca2c70bf472c18241073dfe4e28e0665092bfc95807ad6da"
    proposal.md#why: "7afdcbbdbc91bc25a2fb9f47053d5cd5166ac2f1977fe264477cf34d98eebaba"
    tasks.md#slice:S1: "1780ea968b8cf2f060455767002f27df1ae0f634e787bb49cd22ce0fb98dc399"
    "design.md#open-question:Нет продуктовых развилок. Запасной ход реализации (если после снятия пересказов файл всё ещё выше лимита) уже выбран: продолжать ужимать на месте, вынос не планировать.": "34cf075f3b46c913c1a0d8ee6953b955f44ad9cd5e24e12274f490a89c751fcd"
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
    design-challenge:
      report: reports/design-challenge-2026-12-31.md
      result: CHALLENGE
    quality-control:
      report: reports/quality-control-2026-12-31.md
      result: OK
      reused: true
    task-readiness:
      report: reports/architecture-task-readiness-2026-12-31.md
      result: WARNING
  invalidation_map:
    design-challenge: first-axis
    quality-control: first-run-reused-existing-ok
    task-readiness: first-run-cache-miss
  changed_before_verify: []
---

## Резюме для разработчика

kit-skill-read-limit — до старта в постановке не хватает бюджета символов и точной страховки чтения. Выбранный путь тот же: ужать протоколы на месте, таблицу глубины и цикл закрытия не выносить.

**Следующий шаг:** проверка сама дописывает эти уточнения и затем называет, можно ли запускать apply.

План правит тексты кита, не код конфигурации. Протокол проверки сейчас 114036 символов и целиком не читается. Цель — не длиннее 90000, чтобы до лимита около 100000 осталось не меньше 10 тысяч. Протокол реализации сейчас 93022 символа, запас 6978. Таблица глубины, исключения и цикл закрытия остаются в том же файле.

## Решения до apply

Равноправных путей нет. Независимый разбор не предлагает вынести таблицу глубины или цикл закрытия: это ломает одно чтение протокола. Недостающие фразы — уточнение уже выбранного ужатия на месте. Их дописывает проверка, без вопроса человеку.

### 1. Бюджет символов и граница дожима

**В чём проблема.** В решении нет записанного бюджета: сколько символов надо снять и что нельзя резать.

**На что влияет.** Исполнитель может снять пересказы и всё ещё не дойти до запаса 10 тысяч, либо начать укорачивать исключения.

**Что в постановке сейчас.** Файл `.cursor/skills/openspec-verify-change/SKILL.md` — 114036 символов. Секция глубины — 19345, таблица — 9231, цикл закрытия — 9100. Решение 8 велит дожимать только если файл всё ещё не читается, хотя приёмка и задача контрольного чтения уже требуют запас не меньше 10 тысяч.

**Что будет дописано.** Бюджет, порог «запас меньше 10 тысяч» в том же решении 8, и граница: ужимать пересказ и текст, который не является исключением и не является единственной копией хода. Таблицу и цикл не выносить.

### 2. Страховка читает тело с начала

**В чём проблема.** Живая страховка при отказе чтения подгружает шаблоны чата и хвост файла. Постановка говорит «тело кусками», но не говорит, что куски идут с начала.

**На что влияет.** При отказе чтения шаги, таблица глубины и цикл закрытия могут не попасть в дочитанное тело.

**Что будет дописано.** Куски собирают тело с начала. Шаблоны остаются форматом вывода. Хвост файла шаги не заменяет.

### 3. Запас реализации и порядок ужатия

**В чём проблема.** Задача замера реализации ссылается не на то решение. Фраза про порядок ужатия читается двояко. Порог «больше 7 тысяч» при текущем запасе 6978 закрывается короткой правкой и не говорит, сколько текста добавит открытая заявка про качество перед финальной сдачей.

**На что влияет.** Исполнитель может ужать реализацию на десятки символов и не оставить места под будущую дописку, либо начать реализацию раньше проверки.

**Что будет дописано.** Ссылка на решения про реализацию и запас. Порядок: сначала проверка, потом реализация. Замер сверяет запас с текстом открытой заявки и записывает оба числа; саму заявку не правит.

## Что меняется в постановке

**Расширение / конфигурация:** нет. Правки только в текстах кита.

**Точки изменения:**

- `.cursor/skills/openspec-verify-change/SKILL.md` — снять внутренние пересказы; таблица глубины и цикл закрытия остаются.
- `.cursor/skills/openspec-apply-change/SKILL.md` — один местный шаг печати сдачи и ссылки на `.cursor/docs/opsx-output-style.md` §5.2.
- `.cursor/rules/command-skill-gate.mdc` — пустой отказ дочитывает тело протокола.
- `.cursor/rules/session-discipline.mdc` и `.cursor/docs/delivery-integrity.md` — та же страховка, без второй процедуры.

**Что НЕ меняется:** исходы глубины, закрытия списка и состав карточки сдачи; путь читателей таблицы; код конфигурации 1С; открытая заявка `quality-gate-before-final-slice`.

**Связанные ADR / архив:** ADR-0024, ADR-0044, ADR-0045, ADR-0046, ADR-0047, ADR-0021, ADR-0022; архивы `2026-12-26-kit-skill-collapse` и `2026-12-26-kit-verify-redundancy`. Подход их не отменяет.

### К сведению

- Прочие протоколы команд уже ниже лимита: создание 58033, ревью 52317, архив 48554, дополнение 47424, исследование 35789. В правку размера не входят.
- Постоянный контекст на момент замера около 19,8 КБ при потолке 34 КБ.
- Заявка вне живой серии.

## Технический аудит (для движка OpenSpec)

### Слои проверки

- **Layer 1 (Гигиена артефактов):** PASS. Чекбоксы и `<!-- slice-gate -->` на месте. `form_mode: n/a`. Несбалансированных ограждений в proposal/design/tasks нет.
- **Layer 2 (Internal Coherence):** WARNING. QC переиспользован: `reports/quality-control-2026-12-31.md`, вердикт OK, 9/9 сценариев, Primary не менялся после отчёта. Внешняя валидность PASS: реестра нет, событий из закрытого перечня нет. User Task Contract pre-check: none. Code-truth: карточки проекта нет, имён процедур 1С нет, пути кита на диске есть. Precedent: дельты только ADDED; `## Blast Radius` заполнен; архивные контракты расширяются, не отменяются (`precedent-documented`). WARNING: S1.9 ссылается на D3 вместо D4/D5; Decision 5 смешивает порядок ужатия.
- **Layer 2.5 (Loop Detection):** PASS. `debug.md` нет. TopicReopen 0, PatchRounds 0.
- **Layer 3 (Problem-Solution Trace):** PASS. Why покрыт требованиями. У каждого требования есть сценарий. 9 сценариев названы в `## Slices`. `scenario-implementation-leak` нет. `comment_suffix` пустой при `marker_style: minimal` — не process-only.
- **Layer 4 (Independent Challenge):** CHALLENGE. Отчёт `reports/design-challenge-2026-12-31.md`. trigger: first-axis. Равноправной развилки нет. Классификатор: G1–G6 = `implementation_invariant`. Repair Loop, не карточка выбора.
- **Layer 5 (Implementation Readiness):** WARNING. Отчёт `reports/architecture-task-readiness-2026-12-31.md`. Критерий 7 OK, не SUBOPTIMAL. G1/G2 — те же две несостыковки текста, старт сами по себе не держат. Блокирующих GAP нет.

### Каскад дельты

- **verify_depth:** full. Первая проверка, снимка не было.
- **changed_before_verify:** пусто.
- **recomputed:** design-challenge@change — first-axis; task-readiness@S1 — cache miss.
- **reused:** quality-control@S1 — прошлый контроль в порядке, набор сценариев и текст Primary те же.
- **escalated:** design-challenge first-axis; task-readiness первый прогон; QC не запускался повторно.
- **серия:** имени заявки в живых сериях нет. Каталог `openspec/roadmaps/archive/` не живая серия.

### Авто-исправлено (Layer 1)

mechanical-замечаний не обнаружено.

### Развёрнутые карточки развилок

Классификатор после разбора: все открытые пункты G1–G6 закрываются допиской текста без смены выбранного пути. Вопрос человеку не задаётся.

- G1 запас ≥10000 не доказан бюджетом.
- G2 Decision 8 и Risks смотрят на отказ чтения, не на запас меньше 10 тысяч.
- G3 нет правила «уникальный ход сначала остаётся у хозяина».
- G4 страховка не требует собрать тело с начала.
- G5 порог реализации «больше 7 тысяч» не защищает дописку заявки качества.
- G6 Decision 8 не разделяет пересказ, единственную копию хода и исключение.

Замер, подтверждённый в этом прогоне: протокол проверки 114036; секция глубины 19345; таблица 9231; цикл закрытия 9100; сохранение отчёта 4635; независимый разбор в протоколе 8143; слой согласованности 12052; загрузка артефактов 3412; протокол реализации 93022 (запас 6978). Шаблоны уже вынесены: `report-header.md` 18966, `chat-summary.md` 11277, `executive-summary.md` 10556, `card-decision.md` 11021, `verdict-card.md` 2986.

Сверка предпосылок: закрытых решений нет, отчётов с `## Premise conflicts` нет.

## Источники

- `reports/quality-control-2026-12-31.md`
- `reports/design-challenge-2026-12-31.md`
- `reports/architecture-task-readiness-2026-12-31.md`
- Алерты: `implementation_invariant` G1–G6; WARNING ссылка S1.9→D3; WARNING Decision 5.
