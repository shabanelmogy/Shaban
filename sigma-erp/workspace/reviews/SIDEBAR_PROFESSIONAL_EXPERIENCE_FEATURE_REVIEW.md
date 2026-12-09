# Sidebar Professional Experience & Mini Icon Rail

| Field | Value |
|---|---|
| Status | Implemented — source-only |
| Owner verification pending | yes |
| Date | 2026-12-08 |
| Tier | L |
| Scope | Shared authenticated shell sidebar, header brand rail, and mobile drawer (`LayoutComponent`, `ShellHeaderComponent`, `SidebarMenuComponent`, `SidebarShortcutsService`, `menu-search.ts`, `styles.scss`) |

## Owner decisions (2026-12-08)

1. Retain single open root group (`multiple="false"` accordion).
2. Persist desktop collapsed/expanded preference per user in `localStorage`.
3. Automatically expand and reveal ancestor groups on external navigation (Appbar shortcuts, in-page links, browser Back/Forward) while preserving exact menu scroll position when clicking a leaf directly inside the sidebar (retaining the 2026-11-01 owner decision).
4. Replace full desktop hiding (`0px`) with a `68px` mini icon rail (`--sigma-navigation-rail-width: 68px`) featuring tooltips, a side flyout popover (`.sigma-rail-flyout`), and an aligned `68px` compact brand mark in `ShellHeaderComponent`.

## Conformance and reconciliation

| Concern | Owning rule | Actual owner / change | Outcome |
|---|---|---|---|
| Desktop mini icon rail & brand alignment | UI1, UI24/25 | `LayoutComponent`, `ShellHeaderComponent`, `SidebarMenuComponent`, `styles.scss` | `280px` ↔ `68px` desktop rail persisted per user via `SidebarShortcutsService.desktopCollapsed`; compact mark + centered border toggle; body-appended `.sigma-rail-flyout` popover with nested subgroups, Pins, and expand button. |
| Mobile drawer Escape & focus return | UI1, UI27 | `SidebarMenuComponent.onSearchEscape`, `LayoutComponent.onMobileDrawerShow/Hide`, `ShellHeaderComponent.focusMenuButton` | Escape with non-empty search clears query and stops propagation so `<p-drawer>` stays open; Drawer `onHide` restores focus to header menu button when closed manually; `Ctrl+K`/`/` focuses search cleanly inside `onShow`. |
| Reveal observer & scroll preservation | UI1, UI28 | `SidebarMenuComponent.ngAfterViewChecked`, `SidebarMenuState.scrollTop` | Self-terminating `420ms` settle timer disconnects `ResizeObserver`; `8px` top inset applied on group reveal; `rememberExpansion()` removed from unconditional `ngAfterViewChecked`; scroll position preserved across rail/expanded switches. |
| Active & open main item styling | UI1, UI24/25 | `sidebar-menu.component.html`, `sidebar-menu.component.scss` | Root headers get a 26px icon pill; expanded/active root items use a distinct primary gradient fill, border, 3px logical-start edge, and solid primary icon badge; opening a new main menu or rail flyout immediately clears active formatting from the previously selected main menu; `:focus-visible` no longer overrides active row backgrounds on click. |
| External navigation vs internal click | UI1 | `SidebarMenuComponent.clickedInsideMenu`, `expandAncestorsOfSelected()` | Internal sidebar/rail/flyout clicks keep scroll fixed; external `NavigationEnd` expands collapsed ancestors and reveals the active leaf. |
| Keyboard & RTL tree navigation | UI25, UI27 | `SidebarMenuComponent.onMenuKeyDownCapture`, `syncPanelListActivePaths`, `isPinTabbable` | Direction-aware `ArrowLeft`/`ArrowRight` in LTR and RTL for both Level-1 `.p-panelmenu-header` and nested `.p-panelmenu-root-list`; `PanelMenuList.activeItemPath` synced so auto-expanded Level-3 items are keyboard-reachable; roving `tabindex` on Pin buttons; visible focus outline on keyboard-active rows. |
| Search UX & highlighting | UI1, UI23 | `menu-search.ts`, `SidebarMenuComponent.filterMenu/highlightSegments`, `en.ts`/`ar.ts` | Multi-token AND matching, alternate-language dictionary fallback, `<mark>` segment rendering (no `innerHTML`), `ArrowDown`/`Enter` from search, `aria-live` result count, empty-state reset button, touch `<kbd>` hidden. |
| Hidden visit normalization | UI1 | `LayoutComponent.recordHiddenVisit` | Normalizes URL through `sidebarShortcutPath` before recording recent visits while collapsed/hidden. |
| Motion & responsiveness | UI1, UI29, Master5 | `layout.component.scss`, `sidebar-menu.component.scss` | Snappier timings (`240ms` desktop width transition, `140ms` row hover, `220ms` chevron, `200ms` row enter + `22ms` stagger capped at `160ms`, `420ms` `sigma-menu-opening` class); `prefers-reduced-motion: reduce` honored. |
| Shared user guide | Master7 | `SHARED_SCREEN_GUIDANCE` (`shared-screen-guidance.ts`) | Updated EN/AR paragraph explaining mini icon rail, flyouts, persistence, external-nav auto-expand, and search Escape behavior. |

## Verification boundary

- **Scoped Karma specs (`ChromeHeadless`)**:
  - `layout.component.spec.ts` + `sidebar-menu.component.spec.ts` + `menu-catalog-access.spec.ts` via isolated `tsconfig` (due to pre-existing TypeScript compilation errors in unrelated feature specs under `src/app/modules/`): **40 of 40 SUCCESS** (`0` failures).
  - `shell-header.component.spec.ts` (previous combined run): **24 of 25 SUCCESS** — the new `shrinks the brand region to 68px with compact mark when desktop navigation is collapsed` test passed; 1 pre-existing failure in `keeps every saved shortcut reachable when the header is narrower than the browser` (`AppbarShortcutsComponent` width source `closest('app-shell-header')` fallback to `.p-toolbar-start` in standalone test root).
- **Scoped ESLint**: Passed with **0 errors and 0 warnings** across all 15 changed `.ts`/`.html` files.
- **Angular development build** (`npm run ng -- build --configuration=development`): **Succeeded with 0 errors** in 158.301 s (`dist/sigma`).
- **RTL asset check** (`npm run rtl:check`): Reported pre-existing drift (`RTL stylesheet is stale. Run npm run rtl.`) without changes to `src/assets/sass/` or `src/assets/css/style.rtl.css` in this scope.
- **Documentation & recipe checks**: `Generate-SigmaRecipes.ps1` regenerated all 8 packets; `Generate-SigmaRecipes.ps1 -Check` passed (`OK` on all 8 packets) and `Check-BookReferences.ps1` passed (`OK - every checked reference resolves`).
- Runtime browser visual acceptance across desktop (`>=992px` expanded & `68px` mini rail + flyout), mobile Drawer (`<992px`), LTR/RTL, and light/dark themes remains owner verification pending.
