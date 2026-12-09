# Workshop labour catalogue and vehicle-service ownership

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Owner decision | Approves the Speed-backed activity design on 2026-12-06. |

The existing Labour Activities screen owns the single activity catalogue. An activity's optional JobType restricts where it can be selected on a labour row. Timed work uses the activity and staff profile from the labour row. Tariff selection retains the existing vehicle-type preference over the general rate. The Job and Estimation groups select vehicle services from the existing VehicleService catalogue independently of labour activity. Preserve existing charge inputs, approval states and time logs.

| Boundary | Frozen change |
|---|---|
| Job and Estimation groups | Keep optional serviceId/serviceName transport names. They refer to VehicleService. |
| Job labour | Add optional labourActivityId/name. Keep staffProfileId. Validate tenant, live record and matching or unrestricted JobType on Add/Update. The tariff minute estimate derives from the row activity and profile. |
| Estimation labour | Add optional labourActivityId/name and staffProfileId/name. Validate selection as on Jobs and preserve the fields when converting an approved estimate. Conversion calculates Job estimated minutes using the same writer rule as direct Jobs. |
| Tariff | Rename WorkshopActivityId to LabourActivityId across persistence and transport. Preserve whole-set replacement, existing context, profile and activity uniqueness, and minute/cost validation. The only activity lookup is LabourActivities. |
| Access | Reuse LabourActivities.Lookup, VehicleService.Lookup and StaffProfile.Lookup. Keep existing route and operation owners. |
| Experimental data | The owner authorized removal of incompatible old experimental data. Remove the 18 old tariff rows and one record in the superseded Workshop Activity catalogue on the verified development target. Clear obsolete activity-as-service references on the seven reviewed groups. Preserve existing Labour Activities, Vehicle Services, Jobs, Estimates, details, time and amounts. Use the applied baseline and exact preflight counts. |
| Seeding | The owner requested valid reference data. Seed three activities with supported JobType values and four tariff rows using the verified Mechanic and Electric profiles. Include one Standard Sedan override and preserve edits on a repeat run. The seed requires the migrated experimental database. |
| UI and verification | Reuse existing routed editors and collection table, tariff workspace and shared lookups. Test selected row/activity mismatch, tariff rule and conversion, compile affected applications, and update the bilingual Workshop guide. |

Speed evidence is the pinned Labour Activities and Labour Tariff screen extracts plus C1803 and C1792. Activity and vehicle service are separate keys in both editors. Labour tariff is matched to designation and activity. Sigma keeps its existing staff-profile and vehicle-type representation.
