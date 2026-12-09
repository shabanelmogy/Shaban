# Rental actual-return validation and guide corrections

| Field | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Source | December 6 entry-to-close review and owner instruction to implement the corrections |

Close records a completed return. Preserve the existing rule that the entered return cannot precede the agreement start. The latest allowed value is the current local wall-clock time, inclusive. Reject a future value before changing the agreement, vehicle, movement or settlement. The close request keeps the same fields and the UI17 local wall-clock representation. The server uses its configured local clock. The browser provides immediate feedback using the operator's local clock. Verify the deployment clock in mounted acceptance.

| Concern | Owner and reference | Applied contract |
|---|---|---|
| Close action | UI09 and BE8, RentalAgreement.Close, Workshop Job close dialog for the UI shape | Existing EditorDialog, dirty-close confirmation, field errors and inline API errors. No new route, permission or write. |
| Dates and validation | UI17/19 and shared `toApiDateTime` | Retain local date transport and give the future date its own translated error. |
| User guide | Master7, existing bilingual Rental guide | Describe the approved quotation item as the master-linked rent source. Describe timesheet save as storing working hours and retaining existing overtime values. Describe the actual return limit. |

Exercise future, valid and repeated returns through the existing service and dialog contracts. This correction needs no schema or data changes.
