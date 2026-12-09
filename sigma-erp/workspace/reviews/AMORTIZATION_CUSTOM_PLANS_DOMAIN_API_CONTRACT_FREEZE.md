| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

# Custom amortization plan vouchers

The owner authorized the December 7 recommendation. Vouchers groups Custom Amortization Plans and Monthly Amortization. The existing automatic schedule and monthly workflows remain. The custom monthly calculation reads approved, explicit installment rows. A custom plan is a financial document or a non-financial plan with a posted funding source. Use the existing common setting to select the mode when the plan is created, persist the choice, and display it. A financial voucher establishes the prepaid balance with balanced Detail lines and posts them only when approved. A non-financial plan reserves the full eligible bill line or prepaid opening-balance line and never posts the initial movement. No parallel automatic schedule may claim that source.

## API and access

All responses use the current Amortization Result<T> envelope. Under /Amortization:

- GET plans?no=&fromDate=&toDate=&amount= uses the plan number, voucher date range and exact total. Returns PlanListRow[] { id,no,date,totalAmount,isApproved,canEdit,canDelete,canApprove }. A bounded complete list rejects overflow.
- GET plans/settings returns { isNonFinancial }. GET plans/{id} returns PlanListRow plus { isNonFinancial,branchId,description,debitAccountId,creditAccountId,sourceKind,sourceId,lines,installments }. Editable line fields {accountId,description,debit,credit}. Installment read {id,date,amount,status}, where status 0 due, 1 reserved in an unposted draft, 2 recognized by a live posted journal.
- POST plans, PUT plans/{id} accept {date,branchId,description,debitAccountId,creditAccountId,sourceKind,sourceId,lines,installments}. Installment write is {date,amount}. Source kind is null/0 bill/1 opening. The financial mode has no funding source and its designated credit account must have net debit funding equal to the plan amount on the initial Detail. The non-financial mode has empty Detail lines, a mandatory valid source for the credit account and branch, and plan total equal to the source amount. Both use server decimal rules and branch access. Edit/delete and replace installments only while unapproved. Successful writes return Result.Id. DELETE plans/{id} removes an unused draft. POST plans/{id}/approval approves and posts atomically where applicable. Plan revocation after approval and after utilization requires a separately authorized correction workflow.
- Reuse existing capabilities: Schedules for plan read and settings; Schedules + AddSchedule and standard lookup grants for create/edit; Schedules + DeleteSchedule for delete; Schedules + ManageApproval for approval; Sources for posted source picker. Enforce equivalent server prerequisites and direct branch scope. The monthly run uses its existing approval, access and journal chain.

## Persistence and integration

Plan header AmortizationPlan, initial lines AmortizationPlanDetail. In the existing AmortizationSchedule table, AmortizationPlanId identifies both the funding reservation (SourceKind 0/1) and an installment (SourceKind 2, StartDate = EndDate = installment date, Amount is entered amount). This reuses the existing source unique locks and vendor/opening-balance protections and the existing RunLine reservation owner. The UI lists plan rows in stable Id order. Approval assigns installment SourceNo to the plan number and snapshots source context. Persist plan number and link its initial journal. Acquire the same allocation and schedule locks as monthly execution. All dependent multi-save operations are atomic.

Automatic previews exclude plan-owned funding rows. Custom previews select approved plan installments only, with one reservation per installment. An installment's accounting date is month-end unless PostAmortizationByPlanDateInCustomVoucher is active. Include the effective date in preview signing. Saving one preview is atomic and creates separate independently approvable runs for each accounting date, using the existing run journal owner. History exposes accounting date and source number. The plan date comes from the due row, and the approval event posts on the saved accounting date. A closed period blocks posting. Delete/void guards retain the run history and release reservations under existing rules. No compatibility calculation for pre-existing experimental custom schedules.

## Implementation order and evidence

1. Persist and validate the plan aggregate, capability prerequisites and branch scope, with draft/approval coverage.
2. Wire the routed register and Details/Monthly Plan editor, XLSX row import, print, Arabic and English guide, and navigation.
3. Integrate preview/reservation/dated journal execution and verify financial, non-financial, duplicate, branch, stale-preview, and fiscal-period scenarios.
4. Generate only the scoped migration after checking drift and the experimental target. Review the full scoped diff, build both owners and run focused tests and changed-file lint. Runtime browser acceptance remains with the owner.

The existing review maps the four images and Speed source to these decisions. UI shapes are screen 08 for the plan, using the routed editor and shared data table, and the existing tabbed monthly workspace. Backend shape is BE15 using JournalVoucherResolver. No AutoMapper mapping is needed for these explicit aggregate projections.

## Integration notes

The route group contains /Amortization and /Amortization/plans, with routed plan create, view and edit. The bilingual guide links each page. Plan detail includes branch/account names and source number for read-only access. The common settings select the new voucher's mode and the custom execution date policy independently.

Prepare uses an optional forSaving query flag. An operator preparing a writable batch uses the same transaction branch scope as Save. A read-only preview uses the actor's visible branches. This prevents a permanent preview-key conflict when the same operator has view-only and transaction access on different branches. A custom preview shows the effective accounting date and links the plan number when the reader has Schedules. The saved monthly journal includes the plan number in the line description. The initial financial journal resolves to its originating plan.

The monthly prepaid report retains its ordinary source contract and excludes custom funding reservations. The fiscal-year read includes approved custom installments and excludes their funding reservation, avoiding duplicate principal. Existing historical report scope is preserved.

## Owner presentation amendment

The first menu entry opens one monthly page with two visible tabs, Regular and Custom. The separate Custom Amortization Plans entry and its editor are accepted as delivered. Each monthly tab owns its own month and prepared rows. The grid pairs source number and description under Detail, with prepaid account, supplier, vehicle and expense as the other columns. The calculation action remains on each expense row. The operator can prepare, export and save from either tab, with count and total below the grid. A successful save stays on the selected tab and offers an authorized link to the saved batches. Administrative coverage and batch deep links retain their separate views without appearing as monthly tabs. The domain API, data and authorization rules are unchanged.
