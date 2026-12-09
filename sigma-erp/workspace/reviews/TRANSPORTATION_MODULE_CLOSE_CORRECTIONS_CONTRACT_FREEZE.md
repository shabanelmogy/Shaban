# Transportation entry and close corrections

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Date | 2026-12-06 |

Owner authorized implementation of the confirmed December 6 review corrections. This handoff covers the existing Transportation routes and APIs.

| Concern | Frozen behavior and owner |
|---|---|
| Schedule integrity | The standalone item API must enforce the agreement editor's required time and both locations whenever the item is a scheduled child. Use the persisted parent ID and extra flag. An existing closed parent continues to reject child updates. A closed agreement's scheduled children also reject standalone deletion. The existing agreement write lock serializes these checks with close. BE8/14 and the prior agreement contract own the rules. |
| Item action state | Expose saved parent state in the existing list and detail projections. Hide Edit for closed parents and Delete for closed scheduled items. A direct edit URL presents a read-only closed item. Keep the current item mode and shared EditorDialog and DataTable owners. UI7/13/15 and the Workshop Job list composition apply. |
| Trip Sheet entry | Keep today's initial trip date for the current month. For another applied month, require the operator to select a date within that month and the agreement's existing window when an authorized window rule applies. Pass the applied month through the existing Trip Sheet dialog input. Reuse the shared calendar and form errors. No API payload change for the month context. |
| Close calendar | Keep the existing UTC civil-day ceiling used by the server and derive the dialog's default and validation from that same date convention. The selected effective date still travels as a date-only value. Use the existing EditorDialog composition and shared date picker as in Workshop Job close. |
| Guide | Reconcile the bilingual Transportation guide with protected schedule history, month context, dated close and approval-driven posting. |

The owner delegated three decisions to the closest Speed-supported behavior. C1151 declares a required drop-off and submits the additional trip against the selected agreement. Require both actual locations for an agreement-owned extra under Sigma's two-leg ownership model. Preserve the tenant/branch guard and use no inferred branch. The server and editor require a positive monthly fare for new or newly verified billing terms. C1335 shows agreement-period billing, but supplies no standalone extra-only tariff or server eligibility evidence. Preserve the existing monthly pricing and period ownership. C1140 closes through the end of the selected day. Adopt that inclusive boundary for signed nonzero charges. Reject a priced entry outside the contract or before verified billing begins. Refuse to close while any unbilled priced extra would sit outside the eligible interval. Correct dates and values using business records.

These decisions supersede the prior optional locations for agreement-owned extras. They leave standalone unowned item locations optional. Existing null locations and locked zero rates require verified business correction for affected rows.

Implement and verify the protected schedule first, then trip validation, billing terms, close and the guide. The VAT report keeps unclassified amounts in Unassigned under its frozen reporting contract. A separately agreed classification contract is needed to change the report's source rules.
