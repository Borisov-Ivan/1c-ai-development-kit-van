---
verify_mode: pre-apply
change: final-slice-transfer-summary
date: 2026-12-06
verdict: NO-GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 0
  accepted_tasks: []
  closed_decisions:
    - id: summary_includes_configurator_objects
      summary: "В сводку переноса отдельным пунктом входит объект, который человек создал или изменил в Конфигураторе."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал включать в сводку объекты из Конфигуратора отдельными пунктами."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md:111"
    - id: summary_shows_deleted_procedure
      summary: "Удалённая процедура показывается в сводке пунктом «удалить при переносе», без ссылки на строку."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал показывать удалённую процедуру пунктом «удалить при переносе» без ссылки на строку."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md:111"
    - id: summary_heading_per_main_configuration
      summary: "Если основных конфигураций больше одной, у каждой свой заголовок с именем. При одной заголовок остаётся «Основная конфигурация»."
      closed_at: "2026-12-06T11:55:00+09:00"
      source: new-user-answer
      confirmed_by: user
      premise:
        claim: "Заказчик выбрал отдельный заголовок у каждой основной конфигурации, когда их больше одной."
        anchor: "openspec/changes/final-slice-transfer-summary/design.md:111"
  refuted_premises: []
  open_decision_id: null
  decision_round: 0
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions:
    - id: post_final_fixes_in_summary
      kind: product-fork
      summary: "Входят ли правки после финального теста в сводку переноса."
    - id: infobase_settings_in_summary
      kind: product-fork
      summary: "Входят ли настройки в базе в сводку переноса."
  artifacts_mtime:
    proposal.md: "2026-12-06T12:12:25+09:00"
    design.md: "2026-12-06T11:57:54+09:00"
    tasks.md: "2026-12-06T12:04:40+09:00"
    debug.md: "2026-12-06T12:37:44+09:00"
    specs/chat-surface-clarity/spec.md: "2026-12-06T11:58:07+09:00"
  last_challenge_at: "2026-12-06T12:37:54+09:00"
  artifact_hashes:
    proposal.md: "14ba2aaed91eb3f210aec7e2a60f04b64d104f8ba05aedebcc44ca33bccc50b9"
    design.md: "652d6fab2b86a84fecd28f70e20a57504e75afd957ed45a4b4ab87b1c042f238"
    tasks.md: "f281bae0086fd4df46527e0134b7e3981aa9740e86d12f5ba052e25fa92677b8"
    tasks.md#normalized: "f281bae0086fd4df46527e0134b7e3981aa9740e86d12f5ba052e25fa92677b8"
    debug.md: "af53b84903e360f39c571dde530c1d1d54cbe4a52f37361ec02d09c1ed00e380"
    debug.md#without-slice-gate: "af53b84903e360f39c571dde530c1d1d54cbe4a52f37361ec02d09c1ed00e380"
    specs/chat-surface-clarity/spec.md: "df7bf1bcf1ea84d55c0c4630b4557b71b6fd81746c7fb4312727c4df6f387447"
    design.md#axis: "0ec3a3803f1fd18b011ef47154ffc4dbe5fc9bb7034ab3b297272607d23948bb"
    design.md#chosen-variant: "d5ce6eb72f4c8bd672c2c3ab2dd2cb77e72d5550a940bf92aa6eb823fa3207f2"
    design.md#verify-decisions: "26558bfd7d2991a44de783430b3d1b85be44df6576cfaa6b2bab6b634dc33929"
    proposal.md#why: "796673742ff77bde56052050c05f19f294e217b0cfd6900dc3d97be740fb6e86"
    specs/chat-surface-clarity/spec.md#requirement:На финальном тесте есть сводка переноса: "028a435f6d9673686797a16448f57e54140f046b8044040fcf64da391f8e7309"
    tasks.md#slice:S1: "af72521d0003b19b664d864882bc95a9e2ae734f1eb794d9d77975d985c46577"
  extend_fingerprints: {}
  promise_unchanged: []
  external_contract_digest: "4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945"
  decision_fingerprints:
    summary_includes_configurator_objects: "2dc1a447bdf56ff671b8510ba4a05828dd67e8873a2454d67ca584d47b68731a"
    summary_shows_deleted_procedure: "07fb5ee2428469b0550d0ed1f0667ee264a7da21bcdd7665bbeb012bcac3bb34"
    summary_heading_per_main_configuration: "279db95c58e0e39b5a2499679d3eaf3eacdb54650532528dc9854f8dd8c03c7a"
  rules_versions:
    .cursor/rules/vertical-slices.mdc: "0738abbc33604efee14a8ba6666d1bea61670eb0e6ac5ee58f350442dc589a17"
    .cursor/rules/code-truth-gate.mdc: "bf8b7f6e9695a9f36b513faff3d9ba78499f283ebf2aa0ef86cacec957b9754f"
    .cursor/rules/precedent-regression-gate.mdc: "875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641"
    .cursor/rules/openspec-specs-gate.mdc: "14459abbd63cdd7140cd58b8ac7d0321a563c29999d1e026805e37ec37a76610"
    .cursor/rules/architect-gate.mdc: "ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86"
    .cursor/skills/openspec-verify-change/SKILL.md: "84381ec54e55ed978b06fab3a08ecd50b8101e1947683ffadf20bfc915260469"
  check_cache:
    hygiene-checkboxes: { result: PASS, scope: tasks.md }
    slice-gate-markers: { result: PASS, scope: tasks.md }
    user-task-contract: { result: PASS, evidence: none }
    external-contract-schema: { result: PASS, evidence: "section absent, no closed-list event" }
    external-validity: { result: PASS }
    scenario-coverage: { result: PASS, evidence: "11/11, QC reused" }
    code-truth: { result: PASS, evidence: "no procedure anchors" }
    precedent-regression: { result: INFO, alert: precedent-documented }
    loop-detection: { result: PASS, AcceptLoop: 0, PatchRounds: 0, TopicReopen: 0 }
    problem-solution-trace: { result: PASS }
    design-challenge: { result: CHALLENGE, report: reports/design-challenge-2026-12-06.md }
    task-readiness: { result: PASS, evidence: "not-run-no-trigger" }
    premise-reconciliation: { result: PASS, evidence: "no refutation" }
    simplicity-check: { result: NOTICE, evidence: "plan-review Why not simpler without path:line" }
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
    design-challenge: first-verify
    task-readiness: first-verify-no-trigger
    premise-reconciliation: first-verify
---

## Резюме для разработчика

final-slice-transfer-summary — до старта нужен ваш выбор по логике сводки переноса.

**Что решить: ответы на пакет вопросов**

От ответов зависит, что попадёт в список «Что переносить». Объекты из Конфигуратора, пункт «удалить при переносе» и отдельный заголовок у каждой основной конфигурации, когда их больше одной, уже выбраны и здесь не пересматриваются.

1. **Правки после финального теста входят в сводку?**
   Перед выкладкой код ещё правят. Сводка финального теста этих правок не видит: журнал правок на этом шаге не пополняется.
   - **A. Снимок финального теста** — в списке то, что было на финальном тесте, и в файле сдачи есть строка, что правки после него в сводку не входят. Но при переносе после этих правок список будет короче кода.
   - **B. Пересобрать сводку после правок** — в список попадут процедуры, изменённые перед выкладкой. Но сборка живёт в контроле перед выкладкой, не только в тексте сдачи.
2. **Настройки в базе входят в сводку?**
   Дополнительные реквизиты и похожие шаги делают в режиме Предприятия. Файла выгрузки у них нет, в список переноса они сейчас не попадают.
   - **A. Пункт «настроить в базе»** — у своей стороны, из закрытой задачи, где шаг записан. Но это не объект Конфигуратора, и ссылки на файл не будет.
   - **B. Не входят** — сводка только про то, что лежит в выгрузке. Шаги в базе остаются в тексте паузы. Но тот, кто переносит по сводке, эти шаги не увидит.

**Следующий шаг:** ответьте на весь пакет в одном сообщении (номера и буквы). После записи ответов: короткая сверка, если уточняется уже выбранное; полная проверка, если меняется момент сборки сводки или сценарий; починка с тем же результатом идёт в реализацию.

Полный отчёт: openspec/changes/final-slice-transfer-summary/reports/verification-2026-12-06.md

План меняет текст сдачи последней части заявки: полная сводка «Что переносить» в чате и в файле этой сдачи, короткая карта до пяти пунктов остаётся, пока финальный тест впереди. Конфигурация 1С не меняется. После ответа в план допишутся правила, без которых пункт переноса пропадает молча: удаление процедуры не доходит до журнала, заголовок двух основных конфигураций совпадает, блок модуля без процедуры и объект Конфигуратора без найденного файла выпадают. Это не отдельный вопрос.

## Решения до apply

### 1. Правки после финального теста

**Цель ЗНИ:** на сдаче последней части виден полный перечень того, что переносить, а не обрезанная карта. Обе ветки этот перечень оставляют; они расходятся в том, входит ли в него код, поправленный уже после финального теста.

**Что в тексте сейчас.** Финальный тест печатает сводку из накопительной карты `reports/code-map.md`. Контроль перед выкладкой правит процедуры, но карту не пополняет. В `design.md` про этот шаг ничего нет.

**Что предлагает план.** Сводка собирается один раз, на финальном тесте, и заменяет короткую карту.

**Почему это развилка.** Список, по которому человек переносит заявку, может не содержать процедур, изменённых перед выкладкой, и ссылки на строки в тех же файлах сдвигаются.

**Варианты решения.**

- **A. Снимок финального теста** — сводка остаётся текстом финального теста; в файле сдачи одна строка, что правки после него в сводку не входят. **Компромисс:** перенос после этих правок идёт по неполному списку.
- **B. Пересобрать сводку после правок** — карта дописывается, сводка собирается заново в отчёте контроля перед выкладкой. **Компромисс:** это правка не только текста сдачи.

**Влияет на:** полноту списка «Что переносить» в момент переноса.

**Что изменится после выбора.** В постановке появится граница: либо сводка — снимок финального теста, либо она пересобирается после правок перед выкладкой.

### 2. Настройки в базе

**Цель ЗНИ:** по сводке видно, что переносить. Обе ветки закрывают файлы выгрузки; они расходятся в том, видны ли шаги режима Предприятия.

**Что в тексте сейчас.** Рецепт паузы уже называет дополнительные реквизиты в базе. В сводку попадают процедуры, формы, макеты и объекты Конфигуратора. У шага в базе файла выгрузки нет, поэтому пункт не появляется.

**Что предлагает план.** Объект, созданный или изменённый в Конфигураторе, — отдельный пункт. Настройки базы в это решение не входят.

**Почему это развилка.** Код, который опирается на дополнительные реквизиты, в продуктиве не заработает, пока шаги базы не повторены. В сводке их нет.

**Варианты решения.**

- **A. Пункт «настроить в базе»** — отдельный пункт своей стороны из закрытой задачи с рецептом. **Компромисс:** ссылки на файл нет, это не объект Конфигуратора.
- **B. Не входят** — в постановке явно сказано, что шаги базы остаются в тексте паузы. **Компромисс:** перенос только по сводке их пропускает.

**Влияет на:** увидит ли человек шаги базы в том же списке, что и процедуры.

**Что изменится после выбора.** Либо сводка получает пункт «настроить в базе», либо в границах плана записано, что такие шаги в сводку не входят.

## Что доработать в постановке

Ждёт ответа на две развилки выше. После ответа дописывается в `design.md` и `tasks.md` без смены уже выбранного:

- **Итог процедуры за всю заявку.** Создана и потом удалена внутри заявки — пункта нет: в продуктиве её не было. Была до заявки и заголовка больше нет — «удалить при переносе», даже без отдельной записи удаления. Иначе — «изменена» или «новая», если создана здесь и заголовок на месте. Предложение описывает итог, не последнюю правку.
- **Удаление доходит до журнала.** Для действия «удалено» проверка ищет отсутствие заголовка, а не наличие. Строка карты без номеров строк.
- **Имя основной конфигурации.** Берётся каталог над `cf`, не сам каталог `cf`. Если имена совпали — путь корня. При нескольких основных конфигурациях заголовок расширения называет и свою основу. Фраза про каталоги `cf` и `cfe` не спорит с правилом разбора путей.
- **Пустая сторона расширений и корень без таблицы.** Фиксированный заголовок, когда ни одно расширение не затронуто. Корень без таблицы путей определён.
- **Объект Конфигуратора.** Строка пишется и когда файл не найден. Ссылка — если файл есть. Реквизит называется вместе с владельцем.
- **Блок модуля.** Пункт уровня модуля со ссылкой на файл. Правило «нет заголовка» относится только к процедурам и функциям.
- **Конец ссылки в чате.** Последняя строка диапазона — `КонецПроцедуры` или `КонецФункции`.
- **Уточнение ADR-0001.** Момент правки в design и в задаче один и тот же; если меняется дата, обновляется индекс ADR.

## Что меняется в постановке

**Расширение / конфигурация:** конфигурация 1С не меняется. Меняется текст сдачи кита.

**Точки изменения:**

- `.cursor/docs/opsx-output-style.md` — абзац сводки на финальном тесте и оговорки потолка в пять пунктов.
- `.cursor/rules/chat-output-budget-full.mdc` — сводка на финальном тесте вне потолка короткой сдачи.
- `.cursor/skills/openspec-apply-change/SKILL.md` — строки форм, макетов и объектов в накопительной карте; на финальном тесте сводка на месте короткой карты.
- `.cursor/rules/vertical-slices.mdc` — одна фраза в строке конечной карточки пакета.
- `openspec/adrs/ADR-0001-chat-facing-vs-agent-facing.md` — пункт, что сводка финального теста выходит за потолок короткой сдачи.

**Что НЕ меняется:** фраза места, основные тесты, вопрос про архив отдельным сообщением после принятия, накопительная карта с номерами задач, короткая карта на промежуточной сдаче.

**Связанные ADR / архив:** ADR-0001 (уточнение, статус Load-Bearing не снимается), ADR-0002 (охват разбора остаётся в карте), архив `2026-10-27-slice-handoff-final-tests` (карточка финального теста сохраняется, сводка добавляется).

### К сведению

- В отчёте ревью плана обоснование, почему не проще, называет файл правила путей без номера строки.
- Слова «в Конфигураторе» в задачах описывают, что сводка перечисляет. Создавать объект метаданных в этой заявке не нужно.
- Секцию внешних указаний не заводил: нового указания из закрытого перечня нет.

## Технический аудит (для движка OpenSpec)

- verify_depth: full. Первый прогон, снимка не было.
- Layer 1 Hygiene: PASS. Чекбоксы, один `<!-- slice-gate -->`, пустых буллетов и незакрытых fences нет. `form_mode: n/a`, задач compile Form.xml нет.
- Layer 2 External validity: PASS. Секции `## External Contract Ledger` нет. Событий закрытого перечня нет: в ledger нет пары `authority` + `external_contract_id`, секций Slice Gate / Extend нет, slice-acceptance нет. Секцию не создавал.
- User Task Contract pre-check: none. DENY-подстрок в `S1.1`–`S1.11` нет. «Конфигуратор» — ALLOW, это описание строки карты, не поручение человеку.
- Slice coherence: опора на прошлый контроль среза S1: взят `reports/quality-control-2026-12-06.md` (Verdict OK). Упорядоченный набор 11 названий `#### Scenario` тот же. Нормализованный текст `**Primary acceptance:**` тот же. Новый полный контроль с нуля не создавался. Детерминированное покрытие: все 11 сценариев названы в `design.md` ## Slices (матрица) и в `tasks.md` (связь со spec / задачи S1.2, S1.1, S1.6, S1.9).
- Code-Truth: OK. Технических имён процедур в backticks нет. `openspec/project.md` в репозитории нет. Закрытых задач нет.
- Precedent: множество MODIFIED/REMOVED пусто (в дельте только ADDED). `openspec/knowledge/_index.yaml` нет. ADR-0001 Load-Bearing, Supersedes в этой заявке не ставится. `## Blast Radius` заполнен, архивный контракт карточки финального теста сохранён. INFO `precedent-documented`.
- Layer 2.5: PASS. AcceptLoop 0, PatchRounds 0, TopicReopen 0. `acceptance_loop_max` 3. Остановки «оставить текст или переписать срез» нет.
- Layer 3: PASS. Why покрыт требованием «На финальном тесте есть сводка переноса». У требования 11 Scenario. Все названы в ## Slices. У среза есть рабочие задачи и ровно один `S1.accept`. Маркеров implementation-leak в THEN нет. `comment_suffix` пуст.
- Layer 4: CHALLENGE, `reports/design-challenge-2026-12-06.md`. Post-challenge classifier:
  - G1, G2, G3, G4, G5, G6, G9, G10 — `implementation_invariant`. Repair не запускался: в том же отчёте есть продуктовые развилки, у них приоритет. `repair_attempt` остаётся 0.
  - G7 → развилка `post_final_fixes_in_summary` (в чат).
  - G8 → развилка `infobase_settings_in_summary` (в чат).
  - Альтернатива «расширение одним пунктом обновить целиком» отброшена: `reopen-blocked: summary_shows_deleted_procedure`, нового факта нет.
  - `supersedes` нет. REJECT нет. GO-saturated не применяется (`decision_round` 0).
  - `last_challenge_at` обновлён: CHALLENGE ушёл в чат.
- Premise reconciliation: якоря трёх закрытых решений ведут на зеркало ответа заказчика (`design.md` § «Решения verify»), не на код. Отчёт разбора предпосылки не опровергает. `refuted_premises` не пополнялся. Поля `confirmed_by` / `source: new-user-answer` не менялись.
- Layer 5: PASS без вызова. Триггер не сработал: задачи правят известные markdown-файлы, нет неизвестного перехвата, неподтверждённого вызова платформы и неизвестной сигнатуры. Маркер «в Конфигураторе» — предмет сводки, не требование создать именованный объект. `manual-config-incomplete` не ставился. Разрывы пути данных классифицированы в Layer 4 как repair, не как отдельный FAIL готовности.
- Простота: `reports/architecture-new-2026-12-06.md`, `mode: plan-review`, секция `## Simplicity Check` с несколькими вариантами есть. «Why not simpler» ссылается на `project-paths.mdc` без номера строки и на постановку прозой, без заголовка требования. Строка «к сведению», в постановку не писалась.
- `open_decision_id` остаётся null: открытые темы не `EC-*` высокого авторитета. Они записаны в `open_known_questions` и в `debug.md`.

## Источники

- `openspec/changes/final-slice-transfer-summary/reports/quality-control-2026-12-06.md` — опора, новый контроль не создавался.
- `openspec/changes/final-slice-transfer-summary/reports/design-challenge-2026-12-06.md` — CHALLENGE, G1–G10.
- `openspec/changes/final-slice-transfer-summary/reports/architecture-new-2026-12-06.md` — только контроль простоты, не источник истины разбора.
- Отчёт готовности задач не создавался.
- Алерты: `precedent-documented`. `manual-config-incomplete` не ставился. `external-contract-*` не ставился. `user-task-contract-violation` нет. `slice-accept-not-self-achievable` нет.
