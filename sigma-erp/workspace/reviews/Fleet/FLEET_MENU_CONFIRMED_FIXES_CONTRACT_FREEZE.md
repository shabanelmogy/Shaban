# Fleet confirmed fixes

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Basis | [Fleet review](FLEET_MENU_FULL_STACK_REVIEW.md) and owner instruction to implement the findings on 2026-12-06. |

- **Current mileage.** The two Fleet service producers save the actual dated workshop movement. Ordinary service registration can advance the vehicle reading only when its value increases and no newer mileage evidence is recorded for the vehicle in the tenant. For equal values there is no vehicle write. At equal event time the greater ordinary reading wins. Direct correction and counter replacement are outside these service operations. The dated history guard uses the same five sources as the alert, with tenant and soft-delete fences and no disclosure of hidden records. The existing Vehicle write lock and one SaveChanges boundary cover the comparison and write on SQL Server. No schema or payload changes.
- **Service Log loading.** UI22 and the Workshop list shape route the pageable list request to the shared shell. The shared table already suppresses its visible mask while the global loader is active. Preserve that behavior and the busy state, and give Refresh a stable icon. Dialog and lookup policies keep their existing owners.
- **Guide and report handoff.** Distinguish the manual Service Log fields, checklist definition and performed items read from purchases. Identify the Daily Service Logs output as Workshop jobs and associated accounting documents. Open movement records for the loaded report date through the existing Service Log route, gated by its existing search grant. The operator can then use the Service Log's own output and filters. No report API, totals or accounting source changes.
- **Repeated accidents.** Add an optional filter in the existing Accident list and print flow. Count distinct incident records per vehicle among authorized rows for the applied date and supported business filters, before paging. Two or more qualifying incidents include that vehicle's individual rows with the existing detail action. Reuse Accident.View and Accident.Report, current branch gates and the existing row model. The table's column filters narrow the displayed incidents after vehicle qualification. A standalone report route, separate Excel output and additional customer selection remain outside this slice.

The booking proof link requires a choice of supported execution producers and their branch, reversal and cancellation contract. Damage repair requires an approved source for vehicle damage marks and the write owner. The provider integrations require real source contracts. These decisions are tracked in the source review.
