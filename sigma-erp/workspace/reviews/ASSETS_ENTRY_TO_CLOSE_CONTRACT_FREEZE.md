# Assets entry to financial close

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |

The owner authorized the corrections and delegated the accounting decisions to the Speed evidence and sound accounting practice. This contract supersedes the prior report projection and calendar-only acceptance for the active screens. The Speed finance guide and the 2026-10-28 Assets and fiscal-year screen captures establish registration, preparation and fiscal-period selection. IAS 16 supports systematic depreciation across useful life and a cutoff at sale classification. Sigma determines its posting and close controls.

| Slice | Frozen decision and acceptance |
|---|---|
| Register and import | Type accounts are posting leaves. Asset registration writes the record without manufacturing unused subledger accounts. In the one-price import, the submitted cost sets original price, asset cost and total cost. Validate the carrying basis and keep title duplicate comparison consistent. Manual pricing fields retain their explicit input contract. |
| Scheduled amounts | Maintain the existing rounded cumulative straight-line schedule and first-month convention. A zero remaining depreciable amount requires no journal. An unsupported method with a positive depreciable balance is a readiness error. Missing positive earlier installments block later posting. |
| Close | Company-admin month close requires due installments linked to effective depreciation journals. Preflight and final serializable close use the same condition. Fiscal-year close uses the month chain to enforce completeness. |
| Reports | Summary, detail and annual figures use effective posted asset installments. Prior includes opening depreciation. Annual selection uses a tenant fiscal year and applies its inclusive start and end dates. The legacy year transport retains its calendar period shape. |
| Type changes | Once assets under a type have depreciation history, prevent remapping the cost and depreciation accounts in place. Future assets may use a new type with new accounts. Preserve original journal links and transfer coverage. |
| Verification | Test normal posting, missing and zero installments, month and fiscal-year boundaries, import basis and reports. Review source, scoped builds, tests and changed-file lint independently. No schema change required. |
