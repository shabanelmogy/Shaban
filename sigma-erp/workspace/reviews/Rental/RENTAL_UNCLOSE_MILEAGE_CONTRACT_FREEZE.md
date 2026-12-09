# Rental odometer correction on Unclose

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Source | December 6 entry-to-close review and owner instruction to implement the corrections |

Close saves the vehicle's pre-return odometer in the settlement case in the same write as its actual reading. Unclose restores that snapshot when the active return still owns the vehicle's current reading. It keeps a different current reading or a reading supported by later vehicle evidence. Use the shared vehicle mileage history reader inside the existing agreement transaction. Keep current authorization, overlap and settlement approval guards. This correction adds a nullable numeric field matching the vehicle odometer type. Existing experimental settlements require verification before applying the clean-start migration.

| Concern | Owner | Applied contract |
|---|---|---|
| Return and reopen actions | BE8, BE14, RentalAgreementLifecycle | Existing action results and state eligibility. No payload change. |
| Odometer correction | BE18, OdometerReading and VehicleMileageHistory | Restore the captured value, including an empty prior reading. Preserve any later value. |

Verify a high erroneous reading, an immediately corrected close and a later valid reading. Inspect the migration diff and apply only its own SQL on the verified experimental database after checking the migration baseline.
