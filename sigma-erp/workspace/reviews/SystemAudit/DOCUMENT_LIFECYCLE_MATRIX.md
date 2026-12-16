# Document lifecycle and approval checks

| Item | Value |
| --- | --- |
| Status | Draft |
| Owner verification pending | yes |
| Baseline | 2026-12-15 · phase one voucher pilot in progress |

[Plan](FULL_SYSTEM_AUDIT_QA_MASTER_PLAN.md) · [Readiness](EXECUTION_READINESS.md) · [Progress](QA_PROGRESS_DASHBOARD.md) · [Vouchers](VOUCHER_QA_VARIANTS.md) · [Lifecycle](DOCUMENT_LIFECYCLE_MATRIX.md) · [Platform](PLATFORM_QA_MATRIX.md) · [Performance and recovery](PERFORMANCE_AND_RECOVERY.md) · [Attempts](QA_EXECUTION_TRACKER.md#attempts) · [Acceptance](QA_ACCEPTANCE_CRITERIA.md)

Use the [current screen owners](../ERP_APPROVAL_SCREEN_REVIEW_TRACKER.md#current-approval-routes) and [approval scope](../ERP_APPROVAL_CURRENT_STATE.md). IDs retain original row numbers. The excluded generic Agreement (01) carries no test credit. These 76 rows assign an owner path and a proposed comparison to every current approval key. They do not imply a common state machine. Other documents, including portal registrations, follow their [platform cases](PLATFORM_QA_MATRIX.md).

## Transition rules

Apply [T13](END_TO_END_TEST_SCENARIOS.md#t13) and [R03](REGRESSION_TEST_MATRIX.md#r03) where applicable. Use [FX08](EXECUTION_READINESS.md#fixtures). For each key freeze the source state name, permitted action, acting role, branch, revision, resulting state, event time and downstream read. Run the allowed path, a disallowed role, a stale revision and a repeated action separately. Record any unsupported transition with evidence. Do not infer deletion, reopening or reversal rights.

| Path | Proposed positive transition | Negative control and retained proof |
| --- | --- | --- |
| S · Shared | Eligible record → direct decision only when supported and no applicable levels or actionable attempt, otherwise assigned decision → next level or final result. | Disabled policy with retained levels, stale version and pending assignment after settings change. A rejected or repeated decision cannot duplicate the operational effect. |
| I · Shared invoice | Eligible draft → direct or final approval and effective journal in one transaction. | Missing account blocks completion. Verify rollback, fixed retry and one source-owned posting. Inspect the six [invoice owners](../UNIFIED_INVOICE_APPROVAL_FEATURE_REVIEW.md#current-invoice-approval). |
| N · Native cycle | The source editor supplies state, allowed decisions and the write. Verify save → pending → approval or rejection against its own contract. | Compare list, native action and history after a failed transition. Unapproval, settlement release and financial Void are separate actions. Apply [A14](ACCOUNTING_VALIDATION_MATRIX.md#a14) only to applicable posted types. |
| M · Stock | Approved prerequisites → authorized stock action → accepted movement and updated balances. | A panel decision alone cannot prove movement. Check partial failure, insufficient capacity and duplicate execution. |
| L · Receipt link | Eligible deposit → linked receipt → authorized receipt decision. | Missing link, restricted branch and opening balance cannot acquire an independent deposit approval. |
| C · Central | Open eligible historical evidence through Approval Documents under the permitted scope. | No independent direct decision. Verify assigned historical work against its own contract. Record an unsupported action separately. |

For all paths compare draft edits, cancellation before completion, rejection, resubmission, old records and downstream consumption where supported. If an effect has been consumed, confirm the required release order before any reversal. Preserve the source ID and history. A lifecycle comparison remains open when the native contract or actor is unresolved.

<a id="exceptions"></a>

## Direct decision exceptions

At the reviewed backend revision, [four types](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs#L25) are excluded from [direct approval](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs#L700). Inspect the [picker history rule](https://github.com/hhelwany/SiGma/blob/a177d6a8881e670742de9e600afdb5be8a22be39/SiGma.Business/Services/Administration/UsersAndSystem/Approvals/DocumentApprovalService.cs#L58) separately. For each type compare a fresh tenant, one with a saved policy and one with only prior run history. The picker hides an unused conditional type. A retained selection or readable history never establishes eligibility for a new direct decision.

| Key | Required control |
| --- | --- |
| [CustomerDeposit](#lc30) | Compare an opening deposit and a linked one. Only the eligible receipt can own approval. |
| [NonRentalMovement](#lc38) | Compare alias history with the separately listed [NRM](#lc69) and verify no second movement. |
| [VehicleExpense](#lc50) | Keep historical reporting available under its access scope. Check no new direct decision or duplicate cost. |
| [ChangeRequestModel](#lc77) | Separate stored model history from [live corrections](#lc76). Confirm the model cannot receive an independent direct decision. |

## Lifecycle ledger

The module owner verifies each transition. Record unique [attempts](QA_EXECUTION_TRACKER.md#attempts) by LC ID and operation. Related cases select evidence and regression scope. They cannot certify the whole lifecycle.

| ID | Key | Action owner | Effect to reconcile | Related cases | Status | Run IDs |
| --- | --- | --- | --- | --- | --- | --- |
| <a id="lc02"></a>LC02 | TaxAdvanceInvoice | I · Shared invoice | Tax invoice eligibility and collected advance before allocation | [T17](END_TO_END_TEST_SCENARIOS.md#t17) [A03](ACCOUNTING_VALIDATION_MATRIX.md#a03) | Not Run | — |
| <a id="lc03"></a>LC03 | Booking | S · Shared | Reservation interval and fleet availability after cancellation | [K096](QA_EXECUTION_TRACKER.md#k096) | Not Run | — |
| <a id="lc04"></a>LC04 | RentalAgreement | S · Shared | Rental agreement charge schedule and settled return | [T11](END_TO_END_TEST_SCENARIOS.md#t11) [K096](QA_EXECUTION_TRACKER.md#k096) | Not Run | — |
| <a id="lc05"></a>LC05 | LeaseAgreement | S · Shared | Signed lease terms and open billing schedule | [T41](END_TO_END_TEST_SCENARIOS.md#t41) | Not Run | — |
| <a id="lc06"></a>LC06 | SalesAgreement | S · Shared | Accepted sale and remaining installments after receipt change | [K049](QA_EXECUTION_TRACKER.md#k049) [K050](QA_EXECUTION_TRACKER.md#k050) | Not Run | — |
| <a id="lc07"></a>LC07 | TransportationAgreement | S · Shared | Contract rate and unbilled trip sheet | [T43](END_TO_END_TEST_SCENARIOS.md#t43) | Not Run | — |
| <a id="lc08"></a>LC08 | TripBooking | S · Shared | Trip assignment and chauffeur availability | [T42](END_TO_END_TEST_SCENARIOS.md#t42) | Not Run | — |
| <a id="lc09"></a>LC09 | PurchaseRequest | N · Native cycle | Open requisition quantity after conversion | [K013](QA_EXECUTION_TRACKER.md#k013) | Not Run | — |
| <a id="lc10"></a>LC10 | PurchaseOrder | N · Native cycle | Outstanding quantity after partial receipt | [K012](QA_EXECUTION_TRACKER.md#k012) | Not Run | — |
| <a id="lc11"></a>LC11 | GoodsReceivedNote | N · Native cycle | Accepted item quantity and pending order balance | [K008](QA_EXECUTION_TRACKER.md#k008) | Not Run | — |
| <a id="lc12"></a>LC12 | PurchaseReturn | N · Native cycle | Returnable quantity and supplier adjustment | [K015](QA_EXECUTION_TRACKER.md#k015) | Not Run | — |
| <a id="lc13"></a>LC13 | Bill | N · Native cycle | Amount open after approved supplier allocation | [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc14"></a>LC14 | CreditNote | N · Native cycle | Remaining invoice tax and credit capacity | [T30](END_TO_END_TEST_SCENARIOS.md#t30) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc15"></a>LC15 | DebitNote | N · Native cycle | Supplier liability and reserved bill portion | [T31](END_TO_END_TEST_SCENARIOS.md#t31) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc16"></a>LC16 | Accruals | N · Native cycle | Effective run and period charges after cancellation | [K005](QA_EXECUTION_TRACKER.md#k005) | Not Run | — |
| <a id="lc17"></a>LC17 | Amortization | N · Native cycle | Monthly schedule and remaining eligible installments | [K006](QA_EXECUTION_TRACKER.md#k006) | Not Run | — |
| <a id="lc18"></a>LC18 | Invoice | I · Shared invoice | Rental source and posted invoice totals | [T01](END_TO_END_TEST_SCENARIOS.md#t01) [A15](ACCOUNTING_VALIDATION_MATRIX.md#a15) | Not Run | — |
| <a id="lc19"></a>LC19 | BillingInvoice | S · Shared | Billing category and VAT snapshot, verify journal applicability | [K040](QA_EXECUTION_TRACKER.md#k040) | Not Run | — |
| <a id="lc20"></a>LC20 | MiscellaneousInvoice | I · Shared invoice | Party terms and eligible invoice amount | [T05](END_TO_END_TEST_SCENARIOS.md#t05) | Not Run | — |
| <a id="lc21"></a>LC21 | TransportationInvoice | I · Shared invoice | Eligible trips and recognized transport charges | [T43](END_TO_END_TEST_SCENARIOS.md#t43) | Not Run | — |
| <a id="lc22"></a>LC22 | LimousineInvoice | I · Shared invoice | Completed service and billed trip count | [T42](END_TO_END_TEST_SCENARIOS.md#t42) | Not Run | — |
| <a id="lc23"></a>LC23 | EquipmentRentalInvoice | I · Shared invoice | Delivered equipment, accepted hours and billed value | [T44](END_TO_END_TEST_SCENARIOS.md#t44) | Not Run | — |
| <a id="lc24"></a>LC24 | Receipt | N · Native cycle | Target capacity, funding and unique receipt journal | [T15](END_TO_END_TEST_SCENARIOS.md#t15) [A02](ACCOUNTING_VALIDATION_MATRIX.md#a02) | Open | [V07](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#lifecycle) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc25"></a>LC25 | Payment | N · Native cycle | Planned allocation and posted funding by purpose | [T29](END_TO_END_TEST_SCENARIOS.md#t29) [A01](ACCOUNTING_VALIDATION_MATRIX.md#a01) | Open | [V07](PHASE_ONE_VOUCHER_AUDIT_RESULTS.md#lifecycle) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc26"></a>LC26 | JournalVoucher | N · Native cycle | Balanced pair and available manual line | [T36](END_TO_END_TEST_SCENARIOS.md#t36) [A11](ACCOUNTING_VALIDATION_MATRIX.md#a11) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc27"></a>LC27 | SaleOrder | S · Shared | Sale order identity and source reservation, establish conversion owner | [T13](END_TO_END_TEST_SCENARIOS.md#t13) | Not Run | — |
| <a id="lc28"></a>LC28 | CashDeposit | S · Shared | Cash and bank balances by source | [T35](END_TO_END_TEST_SCENARIOS.md#t35) [A10](ACCOUNTING_VALIDATION_MATRIX.md#a10) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc29"></a>LC29 | CardTransactionBankTransfer | S · Shared | Clearing, fees and net bank settlement | [T34](END_TO_END_TEST_SCENARIOS.md#t34) [A09](ACCOUNTING_VALIDATION_MATRIX.md#a09) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) · [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc30"></a>LC30 | CustomerDeposit | L · Receipt link | Linked receipt branch and deposit liability | [T16](END_TO_END_TEST_SCENARIOS.md#t16) [A04](ACCOUNTING_VALIDATION_MATRIX.md#a04) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc31"></a>LC31 | PDCReceivable | S · Shared | Outstanding, matured or returned instrument | [T32](END_TO_END_TEST_SCENARIOS.md#t32) [A07](ACCOUNTING_VALIDATION_MATRIX.md#a07) | Open | [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc32"></a>LC32 | PDCPayable | S · Shared | Issued instrument and clearing state | [T33](END_TO_END_TEST_SCENARIOS.md#t33) [A08](ACCOUNTING_VALIDATION_MATRIX.md#a08) | Open | [Cycle 04](QA_EXECUTION_TRACKER.md#wave-one-banking) |
| <a id="lc33"></a>LC33 | StockTransfer | M · Stock | Paired warehouse quantities and in-transit state if supported | [T40](END_TO_END_TEST_SCENARIOS.md#t40) | Not Run | — |
| <a id="lc34"></a>LC34 | ItemIssue | M · Stock | Issued quantity and linked job cost | [T39](END_TO_END_TEST_SCENARIOS.md#t39) | Not Run | — |
| <a id="lc35"></a>LC35 | ItemReturn | M · Stock | Returned quantity against original issue | [K134](QA_EXECUTION_TRACKER.md#k134) | Not Run | — |
| <a id="lc36"></a>LC36 | DeliveryNote | S · Shared | Equipment out, returned and available to invoice | [T44](END_TO_END_TEST_SCENARIOS.md#t44) | Not Run | — |
| <a id="lc37"></a>LC37 | DeliveryMovement | S · Shared | Outbound odometer and collection reference | [K086](QA_EXECUTION_TRACKER.md#k086) | Not Run | — |
| <a id="lc38"></a>LC38 | NonRentalMovement | C · Central | Legacy alias history and distinct operational NRM owner | [K087](QA_EXECUTION_TRACKER.md#k087) | Not Run | — |
| <a id="lc39"></a>LC39 | WorkshopMovement | S · Shared | Workshop transfer, return and availability | [K089](QA_EXECUTION_TRACKER.md#k089) | Not Run | — |
| <a id="lc40"></a>LC40 | Asset | S · Shared | Capitalized cost and first depreciation period | [T45](END_TO_END_TEST_SCENARIOS.md#t45) | Not Run | — |
| <a id="lc41"></a>LC41 | EquipmentSalePreparation | S · Shared | Prepared sale unit and eligibility for sale | [K048](QA_EXECUTION_TRACKER.md#k048) | Not Run | — |
| <a id="lc42"></a>LC42 | EquipmentMasterAgreement | S · Shared | Equipment unit allocation and remaining order capacity | [K047](QA_EXECUTION_TRACKER.md#k047) | Not Run | — |
| <a id="lc43"></a>LC43 | LeaseMasterAgreement | S · Shared | Approved unit count and child lease | [K071](QA_EXECUTION_TRACKER.md#k071) | Not Run | — |
| <a id="lc44"></a>LC44 | RentalMasterAgreement | S · Shared | Eligible rental quote and inherited agreement terms | [K095](QA_EXECUTION_TRACKER.md#k095) | Not Run | — |
| <a id="lc45"></a>LC45 | Quotation | S · Shared | Equipment quotation revision and accepted reference | [K046](QA_EXECUTION_TRACKER.md#k046) | Not Run | — |
| <a id="lc46"></a>LC46 | SalesQuotation | S · Shared | Sales quote revision, tax and agreement eligibility | [K051](QA_EXECUTION_TRACKER.md#k051) | Not Run | — |
| <a id="lc47"></a>LC47 | LeaseQuotation | S · Shared | Accepted lease tariff and term | [T41](END_TO_END_TEST_SCENARIOS.md#t41) | Not Run | — |
| <a id="lc48"></a>LC48 | RentalQuotation | S · Shared | Rental quote tax and effective tariff | [K094](QA_EXECUTION_TRACKER.md#k094) | Not Run | — |
| <a id="lc49"></a>LC49 | LimoQuotation | S · Shared | Quoted route, customer and selected fare | [K077](QA_EXECUTION_TRACKER.md#k077) | Not Run | — |
| <a id="lc50"></a>LC50 | VehicleExpense | C · Central | Historical expense identity and report inclusion, establish writer | [T13](END_TO_END_TEST_SCENARIOS.md#t13) | Not Run | — |
| <a id="lc51"></a>LC51 | VehicleServiceBooking | S · Shared | Booked slot versus performed work | [K063](QA_EXECUTION_TRACKER.md#k063) | Not Run | — |
| <a id="lc52"></a>LC52 | Accident | S · Shared | Driver, movement and charged incident | [K064](QA_EXECUTION_TRACKER.md#k064) | Not Run | — |
| <a id="lc53"></a>LC53 | Job | S · Shared | Job authorization, parts issued and returned | [T39](END_TO_END_TEST_SCENARIOS.md#t39) | Not Run | — |
| <a id="lc54"></a>LC54 | WorkOrder | S · Shared | Accepted work, labor and inventory cost | [T39](END_TO_END_TEST_SCENARIOS.md#t39) | Not Run | — |
| <a id="lc55"></a>LC55 | JobEstimation | S · Shared | Approved estimate lines and insurance split | [K144](QA_EXECUTION_TRACKER.md#k144) | Not Run | — |
| <a id="lc56"></a>LC56 | TimeSheet | N · Native cycle | Authorized hours and equipment billing | [T44](END_TO_END_TEST_SCENARIOS.md#t44) | Not Run | — |
| <a id="lc57"></a>LC57 | Attendance | S · Shared | Worked days and overnight shift classification | [K113](QA_EXECUTION_TRACKER.md#k113) | Not Run | — |
| <a id="lc58"></a>LC58 | Overtime | S · Shared | Recalculated hours and payroll contribution | [K118](QA_EXECUTION_TRACKER.md#k118) | Not Run | — |
| <a id="lc59"></a>LC59 | Leave | S · Shared | Available days and paid leave dates | [K116](QA_EXECUTION_TRACKER.md#k116) | Not Run | — |
| <a id="lc60"></a>LC60 | PayrollRuns | N · Native cycle | Payable run, salary voucher and settlement | [T18](END_TO_END_TEST_SCENARIOS.md#t18) [T37](END_TO_END_TEST_SCENARIOS.md#t37) | Not Run | — |
| <a id="lc61"></a>LC61 | CustomerRequest | S · Shared | Customer identity and closed request visibility | [K178](QA_EXECUTION_TRACKER.md#k178) | Not Run | — |
| <a id="lc62"></a>LC62 | CollectionMovement | S · Shared | Inbound leg and next vehicle location | [K090](QA_EXECUTION_TRACKER.md#k090) | Not Run | — |
| <a id="lc63"></a>LC63 | CustodyMovement | S · Shared | Custodian assignment and release | [K085](QA_EXECUTION_TRACKER.md#k085) | Not Run | — |
| <a id="lc64"></a>LC64 | Deduction | S · Shared | Effective deduction and next payslip | [K114](QA_EXECUTION_TRACKER.md#k114) | Not Run | — |
| <a id="lc65"></a>LC65 | DepreciationEntry | S · Shared | Period charge and carrying value | [T45](END_TO_END_TEST_SCENARIOS.md#t45) | Not Run | — |
| <a id="lc66"></a>LC66 | DriverTimeSheet | S · Shared | Driver hours by agreement and report | [K092](QA_EXECUTION_TRACKER.md#k092) | Not Run | — |
| <a id="lc67"></a>LC67 | ItemRequisition | S · Shared | Requested quantity and remaining conversion capacity | [K128](QA_EXECUTION_TRACKER.md#k128) | Not Run | — |
| <a id="lc68"></a>LC68 | LeaseInquiry | S · Shared | Inquiry party and linked quotation | [T41](END_TO_END_TEST_SCENARIOS.md#t41) | Not Run | — |
| <a id="lc69"></a>LC69 | NRM | S · Shared | Staff, non-revenue interval and vehicle availability | [K087](QA_EXECUTION_TRACKER.md#k087) | Not Run | — |
| <a id="lc70"></a>LC70 | Provision | S · Shared | Due installments and monthly posting | [K007](QA_EXECUTION_TRACKER.md#k007) | Not Run | — |
| <a id="lc71"></a>LC71 | SalaryVoucher | S · Shared | Payroll-owned cancellation and staff balance | [T37](END_TO_END_TEST_SCENARIOS.md#t37) | Open | [Cycle 02](QA_EXECUTION_TRACKER.md#wave-one-follow-up) |
| <a id="lc72"></a>LC72 | StaffTimesheet | S · Shared | Shift row and effective overtime | [K108](QA_EXECUTION_TRACKER.md#k108) | Not Run | — |
| <a id="lc73"></a>LC73 | SupportRequest | S · Shared | Assigned owner, SLA target and closure | [K199](QA_EXECUTION_TRACKER.md#k199) | Not Run | — |
| <a id="lc74"></a>LC74 | TrafficFine | S · Shared | Fine number, liable agreement and charge | [K017](QA_EXECUTION_TRACKER.md#k017) | Not Run | — |
| <a id="lc75"></a>LC75 | Transaction | S · Shared | Supplier order and vehicle line quantity | [K141](QA_EXECUTION_TRACKER.md#k141) | Not Run | — |
| <a id="lc76"></a>LC76 | DataEntryCorrection | S · Shared | Correction scope and immutable change history | [K042](QA_EXECUTION_TRACKER.md#k042) | Not Run | — |
| <a id="lc77"></a>LC77 | ChangeRequestModel | C · Central | Preserved model and separate live correction reference | [K043](QA_EXECUTION_TRACKER.md#k043) | Not Run | — |
