# Debug

## Extend — 2026-12-25

- Источник: repair-from-verify; `reports/verification-2026-12-25.md`; `reports/design-challenge-2026-12-25.md`; `reports/quality-control-2026-12-25-2.md`
- Architect Gate: `reports/design-challenge-2026-12-25.md`
- Следующий шаг: повторная полная проверка постановки

### Что изменено

- `proposal.md`: раздел «Результат»; пункты What Changes 2 и 7; Capabilities `kit-protocol-coherence` и `change-series-roadmap`
- `specs/kit-protocol-coherence/spec.md`: MODIFIED «Создание заявки читает один источник» (сценарии «Открытая заявка без требований», «Открытая заявка с требованиями и задачами», «Каталога открытой заявки не видно», «Требования есть, списка задач нет», «Находка до списка задач»); ADDED «Копии следующего шага не задают свою пару» (сценарий «Копия ведёт на хозяина»); ADDED «Просмотр состояния не пишет суммы и не спрашивает границу» (сценарий «Просмотр не пишет суммы»); ADDED «Разбор чужого дефекта не требует сюжета подписи» (сценарий «Дефект не про подпись»)
- `specs/change-series-roadmap/spec.md`: требование «Проверка узла не выписывает второй расчёт статусов»; сценарий «Проверка узла считает как просмотр»; сценарий «Просмотр не пишет суммы» снят из этой группы
- `design.md`: Context (ADR-0021, ADR-0022, ADR-0026); Non-Goals (граница пошагового разбора); Behavior Contract строки 3, 5, 6, 7; Decisions 3, 5, 9, 10, 11; Blast Radius; таблица Slices, покрытие сценариев, чеклист приёмки; Risks
- `tasks.md`: S1.1, S1.6, S1.8, S1.10, S1.17, S1.18, S1.22, S1.23, S1.24, S1.25, S1.26, S1.27, S1.28, S1.accept; S2 metadata, S2.2, S2.3, S2.8, S2.9, S2.10, S2.11, S2.13, S2.14, S2.20, S2.21, S2.22, S2.accept, slice-gate S2; S3 metadata, S3.1, S3.7, S3.24, S3.28, S3.31, S3.accept, slice-gate S3
- `design.md`: покрытие сохранённых сценариев MODIFIED «Создание заявки читает один источник»

### Disposition

| Тема | Источник | Disposition |
|---|---|---|
| G1 | design-challenge | accepted |
| G2 | design-challenge | accepted |
| G3 | design-challenge | accepted |
| G4 | design-challenge | accepted |
| G5 | design-challenge | accepted |
| G6 | design-challenge | accepted |
| G7 | design-challenge | accepted |
| G8 | design-challenge | accepted |
| W1 | quality-control | accepted |
| W2 | quality-control | accepted |
| QC-G1 | quality-control | accepted |
| QC-G2 | quality-control | accepted |
| QC-G3 | quality-control | accepted |
| QC-G4 | quality-control | accepted |
| QC-G5 | quality-control | accepted |
| QC-G6 | quality-control | accepted |
| QC-G7 | quality-control | deferred: соседние остатки вне текста задач, полноту срезов не нарушают |

### Темы

G1, G2, G3, G4, G5, G6, G7, G8, W1, W2, QC-G1, QC-G2, QC-G3, QC-G4, QC-G5, QC-G6, QC-G7

## Extend — 2026-12-25-2

- Источник: repair-from-verify, попытка 2; `reports/design-challenge-2026-12-25-2.md`; `reports/quality-control-2026-12-25-3.md`
- Architect Gate: `reports/design-challenge-2026-12-25-2.md`
- Следующий шаг: повторная полная проверка постановки

### Что изменено

- `proposal.md`: раздел «Результат» — источник находки без блока
- `specs/kit-protocol-coherence/spec.md`: требование «Создание заявки читает один источник» (источники находки, правила правки, след, повтор проверки решения; сняты парные сценарии «Открытая заявка без требований» и «Открытая заявка с требованиями и задачами»); сценарий «Находка до списка задач»; требование «Просмотр состояния не пишет суммы и не спрашивает границу»; сценарий «Просмотр не пишет суммы»
- `specs/change-series-roadmap/spec.md`: требование «Проверка узла не выписывает второй расчёт статусов»; сценарий «Проверка узла считает как просмотр»
- `design.md`: Behavior Contract строки 3 и 7; Decisions 3 и 11; Non-Goals; Existing Mechanisms; таблица Slices и чеклист S1; Risks
- `tasks.md`: шапка S1, S1.1, S1.6, S1.18, S1.24, S1.25, S1.26, S1.27, S1.28, S1.29, S1.30, S1.accept, slice-gate S1; S2.11, S2.21; S3.26, S3.31. Задача S1.23 снята: её закрывает S1.6

### Disposition

| Тема | Источник | Disposition |
|---|---|---|
| G1 | design-challenge-2 | accepted |
| G2 | design-challenge-2 | accepted |
| G3 | design-challenge-2 | accepted |
| G4 | design-challenge-2 | accepted |
| G8 | design-challenge-2 | accepted |
| G9 | design-challenge-2 | accepted |
| G10 | design-challenge-2 | accepted |
| G11 | design-challenge-2 | accepted |
| G12 | design-challenge-2 | accepted |
| W1 | quality-control-3 | accepted |
| W2 | quality-control-3 | accepted |
| W3 | quality-control-3 | accepted |
| S-1 | quality-control-3 | accepted |
| S-3 | quality-control-3 | accepted |
| S-5 | quality-control-3 | accepted |
| S-2 | quality-control-3 | deferred: порядок номеров не влияет на исполнение |
| S-4 | quality-control-3 | deferred: висячее имя не ломает срез |
| S-6 | quality-control-3 | accepted: парные сценарии сняты |

### Темы

G1, G2, G3, G4, G8, G9, G10, G11, G12, W1, W2, W3, S-1, S-2, S-3, S-4, S-5, S-6
