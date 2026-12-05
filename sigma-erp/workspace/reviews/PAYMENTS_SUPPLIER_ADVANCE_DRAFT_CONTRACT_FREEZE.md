# Supplier advance payment draft

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | UI08 and BE15. Select, create, edit, read and filter supplier advance drafts. |

Screenshot 7 and Speed controller C1376 (type 71) establish the supplier lookup, currency, amount and wording, method, detail, documents, and the absence of inline allocation. The existing routed Payment editor and its shared currency, amount and method controls supply the layout. Bank/card specifics follow the existing method contract. The local Odoo payment reference confirms that a standalone vendor transaction need not select a bill at registration. The screenshot contains no journal lines, account link, or settlement rule. Sigma has a source-owned Bill Loan Down Payment and a seed chart entry called Supplier Advances, but no active supplier-advance posting link or confirmed independent settlement contract.

Use `AdvancePayment = 7` in the existing integer Purpose column. Add and Update use the existing Payment create and edit capabilities, scoped Supplier validation, branch, method, currency snapshot and attachment contracts. Validate exactly one positive payment amount at the voucher date with no posting lines. Persist as pending. Keep the existing read mapping and purpose filter. The existing form's Save/Document controls apply. A read or save never creates a journal. Advance approval is blocked at the backend and shown as pending accounting confirmation on the editor. Disallow applying the new type to an existing journal-backed record. No database migration, backfill or configuration change is needed.

Approval, posting and later application to supplier bills remain blocked pending confirmation of the debit account and settlement owner. A Supplier lookup and the absence of an allocation grid alone do not establish the debit account. The existing payment-method credit rule is the proposed counterpart. Existing Bill loan down payments retain source ownership. The current independent Payment editor offers Save and has no dedicated print action.

## Owner decision — supplier group accounting

The owner confirmed that the debit posts to the supplier's group account. This supersedes the draft-only approval boundary above. Use the established Contact Groups Link Accounts resolver in read-only account-resolution mode for the advance. The posted debit retains the supplier on the line. The credit uses the configured payment-method account. The previous approval, money, approval/rejection/void, and shared-journal checks apply. Missing or conflicting account links produce the existing localized Payment accounts error. The existing Bill allocation flow recognizes posted debits for the same supplier, account, branch and currency. Present its existing shortcut for an approved advance. No allocation is written when the advance is saved or approved.

The owner asked to apply the same accounting to Customer Payment. Both types now use the same read-only group-account resolution during approval and eligible currency-journal rebuilding. Customer Payment was already posting to the linked customer group when configured. The amendment removes automatic group-account completion during these Payment operations. The existing Payment account error keeps an unapproved document pending if the account link is missing.

## Implementation reconciliation

| Contract | Evidence |
|---|---|
| UI08 payment editor | `payment-purpose.ts` enables Advance Payment. The existing editor composes supplier selection, document currency, a single amount, amount in words, method-specific fields, note and Documents. |
| BE15 approval | `PaymentService` verifies a live supplier and a single payment amount at the voucher date. The service uses the existing Link Accounts and journal resolver. The party remains on the debit line. The method account credits the same amount. |
| Persistence | The existing integer `Payment.Purpose` holds value 7. The existing snapshot and amount line store the selection. Schema and data actions are inapplicable. |
| Supplier settlement | The approved voucher presents Open Supplier Bills under existing access checks. `BillService.Allocation` uses the supplier, group account, branch, currency and posted debit to identify the advance. |
| In-app guide | `payments-topic.ts` covers the form, both group-account rules and subsequent Bill allocation in Arabic and English. |
| Automated verification | The Angular payment editor/list Karma run passed 29 tests. ESLint passed on the changed Angular files. The API and test projects compiled. All four group-account regression cases and both method-option tests passed in the broader backend run. The broader run passed 16 of 17 tests, with an existing payable-cheque test failing on `AccountClassificationBankRoleMismatch`. |
| Owner verification | Open the new Advance Payment form, save an advance, approve it against configured accounts, inspect its journal and allocate it from an eligible Bill. Repeat approval with an unlinked group to confirm the message. |

Suggested commit subjects:

- Angular: `Enable supplier advances in the Payment editor`
- API: `Post supplier advances and customer payments to linked group accounts`
- Documentation: `Record supplier advance and customer payment group accounting`
