# Expense Report By Account — maintenance and evolution plan

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |

## Impact and implementation order

1. Keep the existing bilingual menu label. Replace its unrelated Account destination with one lazy Reports route and its own current-access requirement.
2. Create the BE17 read-only report over the existing supplier, bill, payment and posted journal sources. Verify document counts, period inclusion, branch and tenant isolation, and the distinction between payable principal and full payment with targeted tests.
3. Compose the UI20 report shell with the date range, searchable supplier filter, shared grid and server totals. Run the same applied filter for separately authorized print and Excel. Add the bilingual Reports guide topic.
4. Verify the scoped build, tests, lint and repository diffs. Leave browser and live database acceptance to the owner.

| Area | Decision | Impact |
|---|---|---|
| Existing menu and reports guide | Extend | One route target and topic |
| Purchasing and payment workflows | Keep | Existing posted document sources are read, with no writes |
| Report query and output | Create | Complete supplier rows, totals, filters and authorized outputs |
| EF model and database | Keep | Existing tables only |
| Shared components and infrastructure | Reuse | No shared abstraction changes |

The accompanying contract records source evidence and the reviewer decisions needed for implementation.
