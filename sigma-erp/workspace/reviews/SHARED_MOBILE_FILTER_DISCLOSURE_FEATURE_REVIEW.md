| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-07 |

# Shared mobile filter disclosure

The owner approved mobile filter collapse across Sigma list and report pages.
The display change consumes the existing control, search, reset, output and
print contracts. The scope covers filter panels and report strips. Transaction
editors and their input forms are outside this change.

| Surface and owner | Evidence and decision |
|---|---|
| UI4 list filter panel | The source inventory found 178 templates using `appFilterPanel`. The existing panel provides the shared button to all consumers. It keeps Search, Reset and projected actions visible when the fields are collapsed. Its local state retains values, dirty state and the mounted advanced section. |
| UI20 report strip | 89 existing strip templates register the shared report imports through their owning component or stock-report import list. The legacy dynamic reports owner also registers the component. Standard field and checkbox roles drive disclosure. Customer Statement and the two age analyses identify their custom field-only groups. Trial Balance retains its compact field and card layout and uses the shared disclosure. |
| Shared button and focus | The native translated button and theme rules live in FilterDisclosureComponent. Existing focusField callers reveal a CSS-collapsed filter region before focusing the requested input. |
| Guide and evidence | The bilingual shared module-guide overview explains the default, toggle and retained actions. UI4 owns the interaction contract. UI20 applies it to reports. |

| Representative range | Check |
|---|---|
| List mobile, intermediate, desktop | Start collapsed at mobile width, keep actions available, and retain values and advanced state on toggle. Preserve the existing intermediate disclosure and expanded desktop presentation. |
| Report widths 320–1440px | Trial Balance fixture checks both sides of the report width threshold, short report height, RTL/LTR, themes and width reserved for the sidebar. Actions, totals and results remain reachable when filters are collapsed. Expanded fields stay within the filter strip. |
| Alternative report owner | Dynamic reports instantiate the shared filter component alongside their existing report and action hosts. Read-only placements and print actions use their existing owners. |

## Verification

- Angular development build passed for the `sigma` target using
  `npm run ng -- build sigma --configuration=development`.
- Scoped Karma run passed 31 specs in Chrome Headless with a mobile window,
  including collapse state, retained selections, field focus and report
  geometry. The regular Chrome Headless run passed 30 before the focus spec
  was added.
- ESLint passed for 103 scoped TypeScript and template files. The existing
  selector naming violation in BillingInvoice is outside this presentation
  change. The initial 104-file run identified that violation.
- Both documentation checks passed, including all eight generated packets.

The browser specs use fixtures. Signed-in per-screen acceptance with real
lookups and report output remains pending.
