---
verify_mode: pre-apply
change: recheck-on-contract-change
date: 2026-12-05
verdict: GO
layer_status:
  layer_1_hygiene: PASS
  layer_2_internal_coherence: PASS
  layer_2_5_loop_detection: PASS
  layer_3_problem_solution: PASS
  layer_4_independent_challenge: CHALLENGE
  layer_5_implementation_readiness: PASS
snapshot:
  acceptance_loop_max: 3
  repair_attempt: 1
  accepted_tasks: []
  closed_decisions:
    - id: show_check_still_holds_line
      summary: "Когда узлы обязательства совпали, старт разрешён и сырые суммы файлов разошлись, вход показывает одну строку: проверка в силе и имя файла, чей текст вне узлов изменился. Новая проверка не начинается."
      closed_at: "2026-12-05"
      source: verify-user-answer
      confirmed_by: user
      premise:
        claim: "Обещание только в абзаце результата при закрытии переписывается под сданное поведение, а итог закрытия эту правку не называет."
        anchor: ".cursor/skills/openspec-archive-change/SKILL.md:204"
  refuted_premises: []
  open_decision_id: null
  decision_round: 1
  decision_round_max: 2
  verify_depth: full
  assumptions_accepted: []
  open_known_questions: []
  artifacts_mtime:
    proposal.md: "2026-12-05T21:36:09"
    design.md: "2026-12-05T21:38:32"
    tasks.md: "2026-12-05T21:37:20"
    debug.md: "2026-12-05T21:37:24"
    specs/contract-staleness/spec.md: "2026-12-05T21:10:41"
    specs/kit-protocol-coherence/spec.md: "2026-12-05T21:10:49"
  last_challenge_at: "2026-12-05T21:26:00+09:00"
  artifact_hashes:
    proposal.md: bb45dd3c14f28110fa9c7f5c5bdbb8b9aa0412ca46b6291fd88e570f9d0b27a1
    design.md: 16bf7af4220c3368a39b769450eef5ce71d7ff64328126d8e113cf6526806c11
    design.md#axis: dc704655d94eb3c95f612860d297adb368cddd2f707f9a106c8640b4ab482af6
    tasks.md: ce046ce5002595f9cb306495cda7de55cf3e1411ca0932cd158ecc63a4202985
    tasks.md#normalized: ce046ce5002595f9cb306495cda7de55cf3e1411ca0932cd158ecc63a4202985
    debug.md: 82a7779952ae0c18b0e123e9249cbe2c1e789e2935a041c4c7c592a8559b5529
    debug.md#without-slice-gate: 82a7779952ae0c18b0e123e9249cbe2c1e789e2935a041c4c7c592a8559b5529
    specs/contract-staleness/spec.md: bd3179cc85880c21cff79b23b5299c71f56f3307eece72a2439a49041acdd751
    specs/kit-protocol-coherence/spec.md: 60bc54409e0e30b0458b52c08189719cf28fe6229aa3c637952982a20d2182d3
  external_contract_digest: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
  decision_fingerprints:
    show_check_still_holds_line: a509278ef40f6e0ceccdbb3f020107778c5e71d31a49e2fa081acaf181f2b942
  rules_versions:
    .cursor/rules/vertical-slices.mdc: 0738abbc33604efee14a8ba6666d1bea61670eb0e6ac5ee58f350442dc589a17
    .cursor/rules/code-truth-gate.mdc: bf8b7f6e9695a9f36b513faff3d9ba78499f283ebf2aa0ef86cacec957b9754f
    .cursor/rules/precedent-regression-gate.mdc: 875bb7841d2ff3e85dc4a8c66c22a413edccc7c6c5536650f1e7e5c9b6aa7641
    .cursor/rules/openspec-specs-gate.mdc: 14459abbd63cdd7140cd58b8ac7d0321a563c29999d1e026805e37ec37a76610
    .cursor/rules/architect-gate.mdc: ebb74e4836dedab588b1b8ce1de2c075d1686910cdf01c80b728c2efb619ff86
    .cursor/skills/openspec-verify-change/SKILL.md: 29f7a88fb39c7fb83d946dcc032ab760953ce931e5f59b6572bb999eaca76416
  check_cache:
    hygiene-checkboxes@S1: pass
    slice-gate-markers@S1: pass
    user-task-contract@S1: pass
    external-contract-schema@none: pass-no-ledger
    external-validity@none: pass-no-event
    scenario-coverage@S1: pass-reused-qc
    code-truth@change: pass-no-symbols
    precedent-regression@kit-protocol-coherence: info-documented
    loop-detection@S1: pass
    problem-solution-trace@change: pass
    design-challenge@change: challenge-repaired-same-rule
    task-readiness@S1: pass-trigger-absent
    premise-reconciliation@show_check_still_holds_line: pass-confirmed
    simplicity-check@architecture-new: pass
  invalidation_map:
    hygiene-checkboxes: first-pass
    slice-gate-markers: first-pass
    user-task-contract: first-pass
    external-validity: first-pass
    scenario-coverage: first-pass-then-reused-after-repair
    code-truth: first-pass
    precedent-regression: first-pass
    loop-detection: first-pass
    problem-solution-trace: first-pass
    design-challenge: first-pass
    task-readiness: trigger-absent
    premise-reconciliation: first-pass
---

## Резюме для разработчика

recheck-on-contract-change — можно запускать apply.

После уже разрешённой разработки служебная правка обзора не останавливает работу. Смена сценария, решения или текста задачи ведёт в проверку этого изменения. Неясную правку закрывает один вопрос. Когда обещание уже стоит в узле, следующая проверка берёт глубину этого узла и записывает снимок. Снимок состояния показывает тот же шаг, что вход.

Уже зафиксировано: если узлы те же, а текст обзора вне них разошёлся, на входе видна строка, что проверка в силе, и имя файла. Новая проверка из-за этой строки не начинается.

**Следующий шаг:** `/opsx:apply recheck-on-contract-change`

Обещание, дописанное только в раздел «Что меняется» или в критерии приёмки, вход не остановит. Закрытие сверит только раздел «Результат».

Полный отчёт: openspec/changes/recheck-on-contract-change/reports/verification-2026-12-05.md

План меняет вход `/opsx:apply`, таблицу глубины проверки, рекомендацию снимка состояния и ветку закрытия. Новых объектов метаданных нет. Рабочие задачи среза S1 открыты, приёмка в конце среза.

### К сведению

Сверка текста в задачах стоит после правок снимка состояния и закрытия. Номера в файле этому не мешают.

## Что меняется в постановке

Меняется решение, когда уже разрешённая разработка снова требует полную проверку. Сравниваются узлы обязательства: ось решения, выбранный вариант, требования и сценарии, причина, срез, текст задач, журнал решений и открытая развилка. Служебный текст вокруг узлов, включая абзац результата во время разработки, вход не останавливает.

Если узел изменился, проверка идёт на глубину этого узла. Если границу провести нельзя, человек отвечает, меняется ли обещание. Ответ «меняет» ведёт к дополнению. Когда обещание уже стоит в находимом узле, следующая проверка берёт глубину этого узла и записывает снимок. Старая запись дополнения шаг не задаёт. Запись задаёт шаг, только если в ней назван каждый изменившийся узел.

Тот же шаг показывают вход разработки и снимок состояния. При совпавших узлах закрытие новый отчёт не пишет, даже если режим в снимке был до разработки, а закрытие идёт после неё.

Связанные договорённости: ADR-0012, ADR-0013, ADR-0014. ADR-0014 не отменяется: у задач по-прежнему два ключа, список читателей нормализованного ключа расширен. Контракт «текст новее отчёта ведёт на проверку» из архива `kit-protocol-coherence` заменён на сравнение узлов; замена записана в таблице последствий.

## Технический аудит (для движка OpenSpec)

Классификатор после Layer 4: все разрывы `implementation_invariant`. Закрытая ось `show_check_still_holds_line` не отменена. Развилка в чат не выносилась. Repair Loop, попытка 1. Повторный `design-challenge` не запускался: формула, сценарии и момент приёмки те же, дописаны уточнение рецепта и задачи починки в неподписанный срез S1.

- Layer 1: PASS. Чекбоксы есть, `<!-- slice-gate -->` есть, `form_mode: n/a`, пустой `comment_suffix` допустим при `marker_style: minimal`.
- Layer 2: PASS. Опора на прошлый контроль среза S1: взят `reports/quality-control-2026-12-05.md` (вердикт OK, Primary и набор названий сценариев не менялись), новый полный контроль с нуля не создавался. Детерминированное покрытие сценариев после дописки: новые задачи ссылаются на уже названные сценарии, новых `#### Scenario` нет. User Task Contract pre-check: none. Code-Truth: технических имён процедур нет, `openspec/project.md` нет. Precedent: MODIFIED `kit-protocol-coherence` / «Старт разработки читает итог проверки» меняет семантику «дополнение новее проверки» и «текст новее отчёта ведёт на проверку»; в `design.md` есть `## Blast Radius` — `precedent-documented` (INFO). Инвариантов базы знаний нет. `Supersedes` load-bearing ADR нет.
- Layer 2.5: PASS. `PatchRounds(S1)` = 1 (`## Extend — 2026-12-05`), `TopicReopen` = 0, `acceptance_loop_max` = 3.
- Layer 3: PASS. Пункты Why покрыты требованиями. У каждого требования есть сценарий. Сценарии названы в `## Slices`. Маркеров implementation-leak в THEN нет.
- Layer 4: CHALLENGE, `reports/design-challenge-2026-12-05.md`. G1–G6 закрыты текстом постановки в том же проходе. Предпосылка закрытого решения подтверждена: `openspec-archive-change/SKILL.md:204` переписывает абзац «Результат», строка 208 не добавляет эту правку в итог. `refuted_premises` не пополнялся.
- Layer 5: PASS. Триггер готовности задач не сработал: задачи называют файлы и разделы скиллов, неизвестной композиции перехвата, неподтверждённого вызова платформы и ручной конфигурации нет. Вызов не запускался. `architecture-new-2026-12-05.md` (`mode: plan-review`) содержит `## Simplicity Check`; строка «к сведению» по простоте не нужна. Для `design-challenge` секция простоты не требуется.
- Внешняя валидность: секции `## External Contract Ledger` нет, события из закрытого перечня нет. Запись журнала без `authority` и `external_contract_id` блокер не открывает.

## Источники

- `openspec/changes/recheck-on-contract-change/reports/quality-control-2026-12-05.md`
- `openspec/changes/recheck-on-contract-change/reports/design-challenge-2026-12-05.md`
- `openspec/changes/recheck-on-contract-change/reports/architecture-new-2026-12-05.md` (простота; не источник истины разбора)
- Алерты: `precedent-documented`
