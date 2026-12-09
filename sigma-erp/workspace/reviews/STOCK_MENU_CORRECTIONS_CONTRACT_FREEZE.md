| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |

# Stock menu corrections

The owner authorized implementation after the [end-to-end review](STOCK_MENU_FULL_STACK_REVIEW.md). This freeze covers changes whose business rules follow from that review and the existing contracts.

| Slice | Owning guidance and source | Accepted behaviour |
|---|---|---|
| Receipt-generated issue | BE8/14, Master4. Existing ItemIssue approval, source provenance and StockBranchBalanceReader | Keep one immutable issue line per verified, unique receipt detail. Multiple receipt details may refer to the same item. Approval sums those quantities for its existing stock guard. Manual and requisition-generated issues retain distinct-item validation. |
| Return reason | BE8, UI19/22, Master4 D4-28. FieldsSettingsService, ItemReturnService and shared Item Return editor feedback | The current tenant's persisted mandatory flag applies to draft create, draft edit and positive approval. Whitespace is empty. Existing pending drafts can be edited to supply a reason. Historical decisions, rejection and void follow their existing rules. The operator receives the localized API validation message and keeps the draft. |
| Purchasing report currency | BE17, UI19/20. StockReportPage, shared SummaryCards and DataTable, existing document currency snapshots | Show the document currency beside original price and amount in both purchasing reports. Compute totals on the server over the whole filtered result, one per identified currency. Show the same totals in cards, print and Excel. Keep unknown-currency rows visible without assigning them a currency or including them in a known-currency total. No exchange-rate conversion. |
| Return issue reference | BE17, frozen report inference and ItemReturn capacity rule | Retain the earliest eligible inferred issue with the same job, stock branch and item, effective no later than the return. Leave it blank where those facts are unavailable. Retain the existing report field and avoid an invented historical foreign key. |

Preserve existing route and operation grants, tenant/live filters, transitions, source IDs, transport pagination and complete export ownership. The Stock guide documents the changed operator outcomes in both languages. These slices use existing data and do not need a schema change.

The owner delegated the choice of stock unit, work closure and the period rule. Use the item's one stock unit for stock purchasing and receiving. There is no conversion factor in the model. Require an open job for new stock commitments and stock issue approval. Leave returns and the eligible reversal of effective documents available after close. Move a documented void's effect to the void date in Detailed Stock. Reconstructing amended or unapproved receipts whose quantities were subsequently edited requires separately persisted movement history.

Credit a purchase-derived issue only when the live same-tenant receipt, PO, PR and requisition line identities prove the same item and job. Preserve the immediate receipt provenance, count only effective issues, and use the same credit in lists, details and approval capacity. Voiding a credited issue reopens the outstanding quantity. The verified procurement chain is required, so a generic receipt for the same item does not fulfil a requisition.
