## Verify decision ledger

```yaml
closed_decisions: []
refuted_premises: []
open_decision_id: null
decision_round: 0
assumptions_accepted: []
```

## Extend — 2026-12-25

- Источник: repair-from-verify по `reports/verification-2026-12-25-2.md`
- Что изменено: дописаны правила цикла закрытия, взгляда на изменённое, сомнения, базы после закрытия, отличающей приёмки и состава скрипта сумм. Одиннадцать сценариев починки и девять новых сценариев цикла названы в срезах.
- Disposition: design-challenge G1–G11 accepted; quality-control W1–W3 и G1–G4 accepted; task-readiness G1–G7 accepted. G5 контроля (плотность S1.26) deferred: сверка не разбивалась.
- Темы: G1, G2, G3, G4, G5, G6, G7, G8, G9, G10, G11; W1, W2, W3.
- Architect Gate: не требовался
- Изменившиеся узлы:
  - `proposal.md` — Why, What Changes, Capabilities, Scope, Acceptance Criteria
  - `design.md` — Context, Goals, Existing Mechanisms, Design Rationale, Implementation Options, Decisions D1–D7, Behavior Contract, Blast Radius, Slices, покрытие, чеклист, Risks
  - `tasks.md` — шапки S1 и S2, S1.1–S1.4, S1.6, S1.8, S1.13, S1.14, S1.18, S1.19, S1.21, S1.24, S1.25, S1.27, S1.28, S1.29, S1.accept, S2.1, S2.2, S2.9, S2.10, S2.12, S2.accept
  - `specs/verify-stop-repeat/spec.md` — требования «Ответ не перезапускает всё», «Стоп по теме», «Уточнение той же темы», «Закрытие списка пунктов», «Фильтр вопросов человеку» и их сценарии
  - `specs/value-efficient-verify/spec.md` — требование «Каскад проверки», сценарий «Смена правила смотрится один раз в конце»
  - `specs/kit-protocol-coherence/spec.md` — требование «Старт разработки читает итог проверки»
  - `specs/pipeline-light-route/spec.md` — требование «Починка с прежним результатом идёт на реализацию»
  - `specs/contract-staleness/spec.md` — требование «Суммы узлов воспроизводимы»
- Следующий шаг: повторная проверка плана

## Extend — 2026-12-25

- Источник: repair-from-verify по `reports/verification-2026-12-25-3.md`
- Что изменено: взгляд после закрытия списка смотрит все накопленные смены правила одним разом; выход без старта назван командой; перед итоговым отчётом один раз считаются дешёвые сверки; итоговый отчёт первого запуска несёт полную глубину; правка контракта поведения человеком снова даёт полный разбор, кроме автоматической дописки.
- Disposition: design-challenge G1, G2, G6, G9, G10, G12, G13, G14, G15 accepted; quality-control W1–W5 и G1–G5 accepted; task-readiness G8, G9 accepted.
- Темы: G1, G2, G6, G9, G10, G12, G13, G14, G15; W1, W2, W3, W4, W5.
- Architect Gate: не требовался
- Изменившиеся узлы:
  - `proposal.md` — What Changes, Scope, Decisions
  - `design.md` — Goals, Design Rationale, Decisions D2–D7, Behavior Contract, Blast Radius, Slices, чеклист, Risks
  - `tasks.md` — шапка S2, S1.1–S1.4, S1.6, S1.8, S1.9, S1.14, S1.17, S1.20, S1.22–S1.29, S1.accept, S2.1, S2.2, S2.9–S2.12, S2.accept
  - `specs/verify-stop-repeat/spec.md` — требования «Ответ не перезапускает всё», «Стоп по теме», «Уточнение той же темы», «Закрытие списка пунктов» и сценарии предела взглядов, сомнения в подходе, незакрытого пункта
  - `specs/value-efficient-verify/spec.md` — требование «Каскад проверки», сценарий «Смена правила смотрится один раз в конце»
  - `specs/kit-protocol-coherence/spec.md` — требование «Старт разработки читает итог проверки»
  - `specs/pipeline-light-route/spec.md` — требование «Починка с прежним результатом идёт на реализацию»
  - `specs/contract-staleness/spec.md` — требование «Суммы узлов воспроизводимы», сценарий «Правка одного требования видна у него»
- Следующий шаг: повторная проверка плана

