# Holidays settings screen

| Item | Value |
| --- | --- |
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Settings → Holidays. Separate HRM screen excluded. |
| Evidence | Settings holidays screenshots 1.PNG and 2.PNG; Speed Settings screen 38, controllers C0431 and C0427. The pinned Odoo rental index does not cover this editor. |

| Concern | Owning block and shared reference | Decision |
| --- | --- | --- |
| List | Screen 01, UI1/3/4/5/6/7; Workshop Job list, DataTable and FilterPanel | Keep search and row actions in the Settings layout. Name and Date map to the only visible ListVM fields; Id is action identity. Dates open in ascending order as pictured. |
| Editor | UI13/15/17/19; EditorDialog, DatePickerDirective and FieldError | Compact one-column Name and Date fields. Create opens with today's local calendar date. View is read-only. Edit hydrates the selected record. Use distinct mode titles and shared date appearance. |
| Actions | UI9/10/28; ConfirmationDialogService | The Speed reference confirms View, Edit and Delete. Confirm deletion by record. Preserve dirty discard and the independent lifetime of a sent mutation. |
| Transport | BE13 and UI2; existing SettingsHolidayModel list and CRUD | List Id, Name and Date. Create sends name/date, update adds id, delete uses id; date is YYYY-MM-DD. Required name up to the server's 50-character limit and required real date. Preserve the Settings admin route and separate HRM endpoint grants. |

The examples are presentation evidence. Existing dates and independent holiday
records require no schema or data changes. This Settings tab does one direct
list read; no reference cache or additional detail requests are required.

## Reconciliation

The Settings route uses the shared feature title, filter panel, grid, editor,
form section, date picker, field errors, and confirmation service. The read
failure offers retry and the edit failure preserves the draft. The grid shows
Name and Date; the list also returns Id for the row menu. Date receives the
shared local-calendar format in both the grid and the editor.

The backend list, Add and Update models were checked against the typed
frontend transport. The endpoint, mapper, tenant/HRM access rules, database
and holiday consumers remain unchanged. No separate request is made to view
or edit fields that the list already supplies. Query timing was not measured.

The bilingual Administration user guide includes the Holidays topic and links
to the Settings tab. It covers search, create with today's date, view, edit,
save, and confirmed deletion. The owner visual check is to open the compact
editor, change the date, and inspect the table and modal in the application.
The implementation and verification were handled by the primary agent.

## Verification

- `npm run build -- --configuration=development --progress=false` passed for
  the Angular application, with the output directed to a temporary directory.

- Focused Karma/ChromeHeadless: four passed. Checks cover the local creation
  date and date-only payload, view/edit separation, invalid-date rejection,
  recovery from a failed save, and cancelled or approved deletion.
- ESLint passed on the changed TypeScript and HTML. PrimeNG API metadata
  accepted the DatePicker inputs. The installed Angular compiler and focused
  component tests also checked the Sigma date directive and its mask input.
- The scoped Git whitespace check, packet drift check, and documentation
  reference check passed. Runtime application and visual acceptance are pending.
