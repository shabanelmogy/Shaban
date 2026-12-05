# Master Agreement unit price lock

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Apply the approved quotation line rate on linked rental agreements |

The owner's instruction makes the approved Master Agreement quotation line the authority for rental rate and unit. Save verifies the master, quotation, customer and vehicle category. An opening action supplies the exact item ID. Direct attachment can resolve one matching item. Ambiguous attachment requires opening from the intended quotation line. Save retains the item identity and recalculates rent. An existing priced link cannot switch to a different source through agreement editing. Invoice and return settlement use the contract's persisted price. Separate charge controls and discounts are outside the lock.

The existing quote type determines the rent unit and the UI shows a read-only rent rate for a linked agreement. The normal routed editor and embedded master opening keep their existing request and permission owners. No rate history or quantity allocation is introduced. The nullable relationship is an additive schema change for agreements that have a source item.

## Implementation and verification

The Agreement detail and write contracts carry the selected quotation item ID. The agreement service resolves a unique line using the approved master, its approved quotation, the customer, rental type, vehicle category and available model. It uses the source rate to recompute rent and preserves the original line on edit. Period generation continues consuming the rent saved on the agreement. Existing unbilled links can resolve an unambiguous source on their next valid save. Ambiguous historical links require explicit item evidence before they can be saved. Issued documents were not changed.

The routed and embedded editors use the current master lookup and tariff request lifecycle. The master price is read-only. The existing permission gate, billing workflow, and shared controls were retained. The bilingual Rental guide documents the route from a specific line. Lookup performance and mounted application acceptance remain pending.

* Backend application and test targets built through the scoped `dotnet test` command. All 18 selected Master-link tests passed. The new regression submitted 3,200, persisted 3,000, denied switching to a second price line on edit, and returned 3,000 from the invoice candidate.
* Angular application compilation passed. All 16 tests in `master-agreement-source-access.spec.ts` passed with the temporary scoped Karma configuration, including applying a different quote price in place of the tariff and locking the input. Changed-file ESLint and scoped whitespace checks passed.
* Applied migration `20261204080011_LockRentalAgreementMasterQuotePrice` over `20261204070745_AddRentalSettlementDriverDocuments` on the verified experimental database `db_a82a9c_sigmaoperations1` at `SQL5106.site4now.net`. Reviewed the bounded SQL first. Readback confirmed the migration history, nullable FK and index. The eight existing linked agreements received no inferred quotation item references or price updates.

Suggested commit subjects are `fix(rental): enforce approved master quotation pricing` for the backend, `fix(rental): lock approved master agreement rent in the editor` for Angular, and `docs(rental): record master price lock verification` for documentation.

## Quotation workflow clarification

The Rental Quotation screen creates a Master Agreement after the quotation approvals. Once the Master Agreement is approved, its item action opens a linked rental contract. A standalone rental starts from Rental Agreements. The source item requires a Master Agreement on the server. Direct attachment in this contract refers to choosing an approved Master Agreement in the rental editor. Future price history remains deferred.
