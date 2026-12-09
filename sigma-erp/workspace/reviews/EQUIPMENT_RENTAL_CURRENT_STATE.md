# Equipment Rental — current state

| Item | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Latest source audit | [Entry through financial close, 2026-12-06](EquipmentRental/EQUIPMENT_RENTAL_ENTRY_TO_CLOSE_FULL_STACK_REVIEW.md) |
| Previous invoice audit | [Setup through draft and subsequent fixes](EquipmentRental/EQUIPMENT_RENTAL_TO_INVOICE_FULL_STACK_REVIEW.md) |
| Latest fixes | [Entry-to-close corrections](EquipmentRental/EQUIPMENT_RENTAL_ENTRY_TO_CLOSE_FIXES_CONTRACT_FREEZE.md) |
| Active repair plan | [Cycle maintenance, data correction and acceptance](EQUIPMENT_RENTAL_CYCLE_REPAIR_MAINTENANCE_EVOLUTION_PLAN.md) |
| Full review | [EQUIPMENT_RENTAL_FULL_STACK_REVIEW.md](EQUIPMENT_RENTAL_FULL_STACK_REVIEW.md) (306 KB, newest at the top) |
| Latest Speed comparison | [Equipment Rental cycle review](EQUIPMENT_RENTAL_SPEED_CYCLE_FEATURE_REVIEW.md) |

Read this first, then open only the needed section of the full review by heading.

## Summary

- Four screens: equipment rental quotations, master agreements, delivery notes, timesheets; plus billing, invoice and financial-status dialogs.
- Source repairs now validate equipment custody between delivery notes and use the same monthly pricing rule in manual and batch invoice creation. Approved zero-hour sheets no longer interrupt hourly invoicing. Runtime and data acceptance are pending.
- Hours wholly before billing are retained for operations. Crossing sheets require a split using actual hours. Approval, generation, posting and financial close check the billing boundary, and agreement finance detects missing or non-writable delivery branches.
- The December 6 corrections allow historical billing-start entry after sale preparation, require reopening before reversing a settling credit, enforce base currency before equipment approval and filter linked quotes from new choices.
- Delivery rows now expose separate date actions and a guided final billing action. The unified invoice list exposes equipment approval status and posting through the existing source controller.
- With Delivery Note policy enabled, handover requires the approved prepared revision. Final Billing loads remaining due periods for the selected returned delivery.

## Contracts and plans in force

- [Reference details contract](EQUIPMENT_RENTAL_REFERENCE_DETAILS_CONTRACT_FREEZE.md): the nine operational fixes.
- [Review fixes plan](EQUIPMENT_RENTAL_REVIEW_FIXES_MAINTENANCE_EVOLUTION_PLAN.md): first slice only.
- [Simplification contract](EQUIPMENT_RENTAL_SIMPLIFICATION_CONTRACT_FREEZE.md) and [domain/API contract](EQUIPMENT_RENTAL_DOMAIN_API_CONTRACT_FREEZE.md); the older operational contract still governs pricing where not replaced.
- [Workflow overview](EQUIPMENT_RENTAL_WORKFLOW_OVERVIEW.md).
- [Due-generation contract](EQUIPMENT_RENTAL_INVOICE_DUE_CONTRACT_FREEZE.md) and [Sales Orders association](EQUIPMENT_MASTER_AGREEMENT_SALES_ORDERS_CONTRACT_FREEZE.md).

## Pending

- Runtime and data acceptance for the December 6 corrections and baseline settlement. Existing foreign-currency agreements need an accounting correction decision.
- Migration `UnifyEquipmentQuantityAndHourDetails` was pending with the owner on 2026-10-30; check the actual migration history before relying on that.
- Missing-logic decisions with the client.
- Target Speed settings and examples for delivery approval levels, hour allowances, return charges and final invoice behavior.

## Useful sections in the full review

- ضبط التوافق التشغيلي قبل مراجعة العميل — ٣٠ أكتوبر ٢٠٢٦
- تنفيذ إصلاحات المراجعة وتعميم هدف التفاصيل المرجعية — ٣٠ أكتوبر ٢٠٢٦
- مراجعة شاملة دون تعديل المصدر — ٣٠ أكتوبر ٢٠٢٦ (cache, loading, performance and contract inventory)
- Current Sales / equipment-rental linkage audit — 2026-10-27
