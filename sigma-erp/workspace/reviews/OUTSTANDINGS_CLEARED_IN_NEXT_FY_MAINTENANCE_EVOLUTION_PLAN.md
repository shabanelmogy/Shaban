# Outstandings cleared in next fiscal year — implementation plan

| Status | Owner verification pending |
| --- | --- |
| Frozen | yes |

The Reports menu points its existing translated entry to `/Account`. There is no matching Sigma route, user-guide topic, or report endpoint. Add one read-only screen (UI shape 07, BE pattern 5). Keep the receipt and journal allocation writers and the Fiscal Year lookup. Replace the menu target in place.

| Decision | Resolution |
| --- | --- |
| Allocation source | Read effective paired journal allocations from the receipt and journal allocation owners. The receipt date is the business date. `AllocationDate` records UTC write time. |
| Report boundaries | The selected period supplies voucher dates. The first configured period starting after its end supplies receipt dates. Include partial settlements and exclude voided or unposted documents. |
| Data and access | Use current company base-currency ledger amounts and document branch read scope. Follow the existing report Read/Export catalog pattern and use the existing Fiscal Year select permission for the page. |
| Output | Complete dataset with locally paged rows, backend total and a full Excel export using the applied year. |

- [x] Run focused provider specifications for dates, document numbers, partial allocations, effective posting, tenant isolation and journal branch visibility.
- [x] Add the report API and wire authorization using the existing catalog.
- [x] Add the Angular route, filter, grid, Excel output, vocabulary and in-app guide.
- [x] Reconcile the scoped diffs, build the isolated server, compile the Angular report templates, run the affected specifications and lint changed Angular files.

The full Angular bundle, browser acceptance, SQL Server integration and performance measurements remain pending. The report uses existing schema and posting owners.
