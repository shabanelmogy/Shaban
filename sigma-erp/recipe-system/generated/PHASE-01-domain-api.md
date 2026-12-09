<!-- GENERATED FILE. DO NOT EDIT DIRECTLY. -->
<!-- Recipe: phase-01-domain-api | Status: canonical-review -->
<!-- Source: recipe-manifest.json + templates/PHASE-01-domain-api.template.md -->
# PHASE 1: Domain, Persistence, and API

Use this packet to establish authoritative server behavior before UI consumers
are finalized.

## Canonical provenance

- master.0: # Sigma Feature Review Master Guide — Canonical - preamble | sha256:3d74ae71fa7ca4d78e3061da8b59c62bf979108fe9529ec4052336a6da002034
- master.1: ## 1. Governance and review principles | sha256:8d6c548e0087fefb50b1d0d1f2ce0a0b65dd9c9a91f764743d0c105dcf96d0a5
- master.2: ## 2. Screenshot and visual evidence policy | sha256:721d81476614305b2a1e7e426b54c3b64048b8efb8462f3573760af392758fda
- master.3: ## 3. Phase model, ownership, and dependencies | sha256:401444b8a3fa2228c28387b28d1c7dab77fe83aeaa3a63a92b385644beacce27
- master.4: ## 4. Required decisions, artifacts, and contract invariants | sha256:1207051ac2a054082ed15757fa0f517541d9ff199351752370645ee7ba00e461
- master.5: ## 5. Continuous quality gates | sha256:6307bbb19d77abf3463fbb16644bcfa0deb3ea3380954ec2ac70dd0fc2f44efe
- master.6: ## 6. Human and AI review protocol | sha256:bd28aa60196f8c328cddc50e40cf2b0be15fce7f63c84580f50c72a2ea381b97
- master.8: ## 8. Packet generation and governance | sha256:90dac99897883d0a9d4e973f60b38f549c45b3511dfd83bd5fe3e389da1eeb04
- backend.0: # Sigma Backend Pattern Book — Draft Canonical - preamble | sha256:11923d5e5fb5a30f2b15e9410f88f8cc3471e6fbffb2d2c23a9f5cf08d2fd60f
- backend.1: ## 1. Step 1 — Entity | sha256:52a1318fd245375c9ebdc492abb38eeb87a8004d48bb1007ade18b500143a030
- backend.2: ## 2. Step 2 — EF configuration | sha256:cf4f75793ea80c2bd92d2b51a51aa3b0d57240be85e4bd11f928737190874460
- backend.3: ## 3. Step 3 — ViewModels | sha256:933970f27dabf7974427031b8da025a0bda06fa7c341134c8f666665299bc4a6
- backend.4: ## 4. Step 4 — AutoMapper profile | sha256:71082c78d7fc27847fa40d49673e9d2e05e7f67440ee62ea8ad9ba0ff7bd5848
- backend.5: ## 5. Step 5 — Interface and service | sha256:6ea9c1a07709480d80b0fc60e5c02659655b745033855bde04b4759377b91aec
- backend.6: ## 6. Step 6 — Controller | sha256:f0f56867e3997a688067c5e5ec7f19070f1f4d621a0d5617e4e9639fdf74eba6
- backend.7: ## 7. ListVM scope rule | sha256:a32c3c557eec2057ea19e2c4233176c5c701135a7c02173f650fa242b9a69091
- backend.8: ## 8. Validation: duplicates, keys, delete | sha256:25c8c824e257a558545cb1475aa83b0e02ccb83c6cd980bc163c4d0840cfd344
- backend.9: ## 9. Search model and filters | sha256:1064b113a9c3badecae45e5ea387980d383a30fa398be6353802ced34de04d27
- backend.10: ## 10. Select and dropdowns | sha256:5492c310ca8d128504e1e223600fba3d8bdfaaacd7ef8907446d57a536edcc06
- backend.11: ## 11. Document numbers (No) | sha256:2c0e7b28f7430754d7a2893ab66323543454932e332db7ca1649e4e1e6d59797
- backend.12: ## 12. Activate and deactivate | sha256:9f0e81c5f9c502123092dbd91de4e11b7886c0575d38a8c715fadece39f252c3
- backend.13: ## 13. Pattern 1 — Normal entity | sha256:fff70facf9c72a34327b268510e4014d6dd0844fbdd9dcda026172514808f5fe
- backend.14: ## 14. Pattern 2 — Master-detail, no financial effect | sha256:8cfb2a257d3163b7536c93baffbee6805603ae1401a4b9c09ba3cf6ecf0594bf
- backend.15: ## 15. Pattern 3 — Master-detail with financial effect | sha256:2a67e3687f3bfa0a7efebf696092451fb126355ab1a07fda77c479eeecc21db1
- backend.16: ## 16. Pattern 4 — Settings | sha256:5b4ec16c72073f397552488bdae7e19dc35019ff8b1f4a921c8313471c3c00d8
- backend.17: ## 17. Pattern 5 — Reports | sha256:6e520119b8b0176bf5baf978b85b9f5744cdbf7078edae0bb77b69d44c237ab0
- backend.18: ## 18. Edge cases | sha256:5d2c42e2ba1b0e93ad515103518d96fad8267ed2bd6a6f935797a75dcc38917b

Approved backend references:

- `SigmaBackend/SiGma.Business/Services/Administration/CompanyAndMasterData/BranchService.cs`
- `SigmaBackend/SiGma.Business/Services/Vouchers/PurchasingAndSuppliers/PurchaseOrders/PurchaseOrderService.cs`
- `SigmaBackend/SiGma.Business/Services/Vouchers/InvoicesAndNotes/Invoices/InvoiceService.cs`
- `SigmaBackend/SiGma.Business/Services/Administration/UsersAndSystem/Settings/ChargeSettingsService.cs`

The Master Guide and canonical books are authoritative; this packet is
derivative. Run recipe `-Check` before use and follow Master8 for drift. Preserve
unrelated changes; source-read-only review still forbids application-source edits.
Each item names the block that owns its rule; this packet restates no values.

## Purpose

- Freeze domain and API contracts consumed by read, write, and action paths.
- Keep server-owned state at the backend boundary.
- Identify persistence, transaction, compatibility, and migration effects.

## Included concerns

- Entity and aggregate shape.
- Entity base class and tenant behavior.
- EF configuration, indexes, required relationships, and migration impact.
- Add, Update, Detail, List, Select, and action DTO separation.
- AutoMapper direction and projection.
- Duplicate business keys, FK validation, delete blockers, and ownership checks.
- Transactions, child reconciliation, calculations, concurrency, and idempotency.
- Endpoint, request, response, paging, filtering, and error contracts.
- Upload persistence and cleanup contracts.

## Explicit exclusions

- Grid layout and row markup.
- Angular form structure.
- Screenshot-derived component selection.
- UI-only permission hiding.
- Running or editing migrations.

## Dependencies and input gate

Required:

- Frozen Maintenance / Evolution Plan when the Master Guide requires one.
- Phase 0 Feature Review Manifest.
- Evidence rows that require stored or returned data.
- Selected backend pattern.
- Scoped backend files and direct consumers.

Missing or Uncertain evidence does not authorize a new entity property or API.
If Phase 1 evidence conflicts with a Frozen maintenance/evolution target contract,
mark the affected plan decision stale and reopen that decision; do not silently
implement a different backend design.

## Procedure

1. Select the simplest backend pattern and entity base.
2. Inventory persisted fields, relationships, and inbound references.
3. Define separate List, Detail, Add, Update, Select, and action contracts.
4. Verify client-editable versus server-owned fields.
5. Verify mapping direction and remove only mappings proven unnecessary.
6. Define duplicate, FK, ownership, state, and delete validation.
7. Trace each reachable execution path, reconcile children explicitly, count
   the saves reached by that path, and record implicit or explicit transaction
   ownership using the canonical backend rule.
8. Define filter parsing, stable paging, and response metadata.
9. Define both declared-failure and transport-failure behavior.
10. Record schema and API compatibility impact.
11. Apply the override and forwarding-method review to the affected backend
    services and controllers (Master5 topic `05/03`).

## Required outputs

### DTO ownership matrix

| Field | Entity | List | Detail | Add | Update | Select/action | Owner and reason |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

### Validation and invariant table

| Invariant | Add | Update | Delete/action | Persistence support | Failure contract |
|---|---|---|---|---|---|
| | | | | | |

### Transaction boundary table

| Method and execution path | Scoped `DbContext` or persistence boundaries | `SaveChangesAsync` calls reached | Child reconciliation before save | Transaction owner | Decision and reason | Required source comment | Manual review |
|---|---|---|---|---|---|---|---|
| | | | | | | | |

Count saves by reachable execution path, not by textual occurrences in the
method. One scoped `DbContext` saving a complete tracked entity graph once uses
EF Core's implicit transaction. Keep or introduce an explicit transaction only
when multiple dependent saves or independent persistence boundaries must commit
atomically. A private helper may rely on its owning method's transaction only
when both share the same scoped unit of work and `DbContext`; record that owner.

Use the applicable source comment at each reviewed decision point:

```csharp
// Removed: EF Core implicit transaction is sufficient.
// Kept: Multiple SaveChangesAsync() calls must be committed atomically.
```

### Endpoint contract

| Operation | Method/route | Request | Response | Authorization/state rules | Transaction | Error behavior |
|---|---|---|---|---|---|---|
| | | | | | | |

Compare the declared endpoint table with actual controller routes and inherited
HTTP actions (BE6). Record service-only methods separately. For an exposed
nonassignable action, trace ordinary-user denial and the administrator's
service response through their actual paths.

### Migration and compatibility decision

| Change | Entity/EF impact | Migration required | Existing consumers | Owner action |
|---|---|---|---|---|
| | | | | |

## Continuous gates

- Repository tenant and soft-delete behavior is understood before adding manual
  predicates.
- Required FK collections are validated by distinct count, not `Any`.
- Add and Update exclude server-owned values.
- A single graph save on one scoped `DbContext` is not wrapped in an explicit
  transaction without a documented technical reason.
- Every retained explicit transaction covers a reachable multi-save or
  multi-boundary consistency requirement from before the first mutation.
- Private persistence helpers have a named transaction owner and use the same
  scoped unit of work and `DbContext` as that owner.
- Calculations remain backend/domain-owned.
- Classify reviewed numeric fields by domain (BE18): shared quantity/hour/meter
  precision and scale rejection, integer counts/identities, financial money
  policy. Reconcile DTO/storage/readers together; experimental data is not a
  reason to retain accidental precision. Round only explicitly derived results.
- Upload paths and abandoned files have an explicit lifecycle.
- API failure responses remain actionable and typed.
- No migration or database command is run by the reviewer.

## Expected handoff

Phases 2, 3, and 4 receive frozen contract tables. Any later contract change
marks affected downstream reviews stale.
