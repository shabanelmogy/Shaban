# Public Plan Comparison

| Item | Value |
|---|---|
| Status | Frozen |
| Owner verification pending | yes |
| Scope | Tier M, side-by-side comparison on the existing customer landing page |

The public landing contract promises comparison of published plans, but the current page only renders individual cards. The published plan response already supplies the fields necessary for a comparison. Speed's editions route R0038 and the dated C0222 controller provide catalogue context, and the pinned Odoo Sales quotation guide shows offer selection preceding confirmation. Neither reference defines Sigma's prices or plan bindings. Keep the sibling portal's accepted public landing shape, card styling, themes and translations.

| Concern | Decision |
|---|---|
| Selection | When at least two plans are published, show a named native checkbox on each card and a short selection instruction. Show the matrix for two selected plans, in published order. Disable additional unselected checkboxes at the limit and allow either selected checkbox to clear. Selection is temporary and uses the current loaded response only. |
| Comparison fields | Columns use plan names. Rows are billing period, support, vehicles, users, branches, drivers, trial days and curated feature previews. Use the public card data and its existing preference labels. A null capacity means unlimited and a missing field shows Not listed. A recorded zero is shown as zero. An absent preview carries no claim that the plan excludes those features. |
| Interaction and design | Keep the matrix inline with the public plan cards, with a visible jump link when ready. Use native column and row headers, an internal keyboard-focusable horizontal scroll region, logical RTL layout, and the existing light and dark tokens. Loading, empty, single plan and error remain in the existing catalogue panel. No new route or dialog. |
| Quote handoff | Each comparable plan can invoke the existing quote-preference action when both choices are recognized. Preserve the customer's contact and count entries and the existing sending and receipt rules. The POST retains its current preference fields. It does not reserve or activate a plan. |
| Backend, cost and boundaries | No new read, lookup, endpoint, permissions, schema or pricing policy. Build a maximum of two columns from the single public response already held in memory. The structured comparison introduces no CRUD report or database operation. |
| Verification | Use a three-plan Angular fixture to check the selection limit, explicit unlimited versus missing, comparison clearance and the quote transfer. Keep the single-plan, catalogue loading and quote behavior in the scoped tests. Build and lint changed files. Visual browser checks remain separately authorized. |
