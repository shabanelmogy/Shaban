| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |

# Banking entry-to-close corrections

The owner authorized the proposed fixes from [the module review](BANKING_ENTRY_TO_CLOSE_FEATURE_REVIEW.md). Implement the corrections in dependency order. Reuse the existing approved source, branch, and journal contracts.

| Slice | Contract and acceptance |
|---|---|
| Cheques | Edit a pending payable through one tracked row with the original concurrency tokens. Its maturity writes a Payment journal with the existing party debit and bank credit. Receivable bounce uses the original collection journal date and branch as evidence and keeps the approved separate bounce entry. Validate restored URL enum values. |
| Journal reservations | A matched receipt cannot be unapproved or voided. Hide those actions using the company-wide reservation of the otherwise visible receipt journal. Recheck with the same BankReconciliation transaction lock used by completion. |
| Source clearing | Resolve the account from the single active posted gross debit line of each source receipt. Reject missing, ambiguous or invalid source journals. Preserve each partial deposit amount and each card gross, commission, input tax and net amount. Reject prior draft journals that do not clear the expected account. Keep payment-source handling governed by its separate frozen amount/sign contract. |
| Void | The owner's 2026-10-20 decision in JOURNAL_ENTRIES_DECISION_SHEET and BE15/01 supersedes historical J-1 wording. Preserve source/journal numbers, original period guard and retained journal lines. Do not generate a reversal journal for an ordinary void. A receivable cheque bounce remains its own action. |
| List and bootstrap | Keep the shared list/modal and financial workspace owners. Use the Card aggregate eligibility pattern and the Cash ownership edges for the Cash register. Keep the page lookup owner for the statement session. Refresh the Bank register after actual grid changes. |
| Closure policy | Requiring a bank statement before month close needs the specific account set and sufficient statement date. Payment-source debit/credit/sign changes need their own decision. Neither blocks independent corrections. |
| Ledger integrity at close | In the existing period consistency check and final close, count live nonvoid approved/posted deposits and card transfers and cleared outgoing cheques dated by maturity when they lack a live approved posted journal in the same fiscal period. Use the existing administrator/check response boundary. Display one separate reason with the combined count. |

BE8 and BE15/01–02 own state and journal validation. The current Bank List, Card Transfer list and JournalVoucherResolver provide the implemented shared owners for the retained routes and operations. UI22/01 governs one loader for the statement workspace. No schema change is required by these slices. Verify code through the affected build and scoped regressions, then reconcile contracts, call paths and the bilingual banking guide. Runtime operator and ledger acceptance remains separate.
