# Rental settlement first delivery

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Evidence | Rental sidebar financial review, settlement evolution plan, current agreement, receipt, deposit and invoice-ledger producers |

The owner authorized starting the plan. The first delivery corrects billing history and prevents duplicate collection against booking deposits. It uses the existing read dialog, shared summary cards and table, rental agreement branch permissions, agreement deposit action and deposit transfer owner. The deposit action retains BE15's journal and transaction boundaries. Billing history is a direct, uncached financial read with the existing local loading and retry owner.

Use posted receivable lines and effective allocations for current invoice balances. Show merged balances at invoice scope and keep draft invoice amounts separate from issued amounts. Withhold a balance when the ledger cannot be attributed or read completely. Keep estimated contract charges and held deposits distinct. Use source currency for deposits and display the invoice currency on balance lines. Contract-earned amounts and signed-rate adjustments belong to the later return settlement calculation.

For deposit capacity, include active, unused same-customer cash receipt balances on the agreement and unassigned held receipt balances linked to its source booking. Once transferred, the receipt's agreement determines its holder. Count the receipt once and check the branch before exposing or consuming its balance. Reuse the explicit deposit transfer workflow and preserve booking provenance. No automatic financial postings from agreement opening.

## Reconciliation of the first implementation slice

| Concern | Owner | Result |
|---|---|---|
| Billing history amounts | RentalAgreementService, RentalInvoiceReceivables and the existing effective allocation policy | Show posted balances per invoice and sum only when the agreement balance is attributable in a single currency. Use saved invoice items for contract coverage and billed amounts. |
| Booking and rental collection | BookingService, RentalAgreementReceiptScope, RentalAgreementService and ReceiptService | A live rental agreement becomes the collection entry point for its booking. The agreement counts held amounts on receipt-linked deposits, including the remaining amount on the source booking. The same cap applies to the agreement action and direct receipt validation. The transfer remains owned by Customer Deposits. |
| Read dialog | Existing agreement list action, EditorDialog, SummaryCards, DataTable and the bilingual Rental guide | Show retention and original receipt amounts, holder, remaining capacity, invoice scope and invoice currency. Existing access and error lifecycle stay with the dialog. |
| Accounting writes | BE15 and existing deposit/JV transaction | Capacity is reread while writing the deposit. No new document type, number, table, index or migration. |

The invoice amount card reflects posted invoice sources. The receivable uses effective allocations, including allocated credits. An earned-at-return figure, net issued amount after separately attributable unallocated credits, unapplied advances and the settlement approval queue still require their plan slices. PDC and opening-balance deposits keep their existing owners. The first delivery does not attest SQL concurrency under load.

## Verification

- The scoped `dotnet test` run for `tests/SiGma.BranchAccess.Tests/SiGma.BranchAccess.Tests.csproj` built Business, ServerAPI and the test project. The filter covered current invoice allocations, held-deposit branch access, booking deposit provenance and BookingReceiptScope. Thirteen passed. The money fixtures use the in-memory provider, which does not materialize the production SQL branch-ownership views. Restricted-branch deposit tests use an explicit non-administrator scope.
- Angular compilation passed with `ngc -p tsconfig.app.json --noEmit`. ESLint passed for the six changed Angular source, template, guide and vocabulary files. Scoped source diffs passed the whitespace check.
- Owner acceptance covers actual browser behavior, allocation and transfer from a verified experimental company, concurrent collection and query timing. No schema changes were needed.

Suggested commits include `fix(rental): reconcile posted receivables and deposit capacity` for the backend, `fix(rental): show invoice balances and held deposits` for Angular, and `docs(rental): record the first settlement delivery` for documentation.
