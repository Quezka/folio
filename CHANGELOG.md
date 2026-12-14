# Changelog

## [0.14.0] - 2026-12-14

- **A fresh look for every screen.** Bigger text and bigger buttons and click targets, easier to read and to hit.
- Empty lists and pages now say what goes there and how to add the first item, instead of showing a blank space.
- Dialog buttons always stay visible, even when the dialog is taller than the window.
- Every screen fits small laptop screens (1366x768) and narrow windows.
- The form and report designer uses the whole width, the datasheet is tidier, and the start page has tiles.

## [0.13.2] - 2026-12-10

- Settings fit narrow windows: the settings column no longer grows wider than the window.

## [0.13.1] - 2026-12-09

- **One look everywhere:** buttons, dropdowns, list rows and toolbar buttons now look and respond the same in every suite app: a soft highlight under the pointer, a press effect, and a clear ring around whatever has the keyboard focus. Dropdowns open the suite's own menu instead of the plain one.

## [0.13.0] - 2026-12-04

- **Folio is now written in Rust.** Your databases open as before: the same SQLite files, saved queries, forms, reports and relationship layouts.
- Access files still work through the same helper: convert them, export to Access, or edit an .accdb in place.
- Reports export to PDF. Updates now come through Quay.

## [0.12.1] - 2026-11-30

- **Start-up screen:** a card in the app's colour with its icon, version and progress shows while it opens, like Quire's. (Suite kit 0.17.0.)

## [0.12.0] - 2026-11-30

- **Resizable panes:** drag the gap between panels to make them wider or narrower; the app remembers the sizes. (Suite kit 0.16.0.)

## [0.11.1] - 2026-11-16

- **Lists and menus open right under their box** when you chose an interface size other than 100% on GNOME (kit 0.15.1).

## [0.11.0] - 2026-11-16

- **Fits split screen:** the window can shrink to half of a 1366×768 screen; pages that need more room scroll sideways instead of pushing the window wider, and the start tiles wrap (kit 0.15.0).
- **Trackpad glide:** a two-finger flick keeps scrolling after your fingers lift, on GNOME too.
- **Roomier text on small screens:** spacing around text no longer shrinks.

## [0.10.2] - 2026-11-16

- **Fits small screens better:** on a small screen or a small window (like a 1366×768 laptop) text and spacing get a little tighter instead of being cut or squeezed, and follow as you resize the window (kit 0.14.0).

## [0.10.1] - 2026-11-15

- **New icon**, drawn like every other Quezka app: the same rounded square in its own plain colour with a white symbol.
- Navigation rail on short screens (a 1366×768 laptop): when the page names under the icons would squeeze together, they move beside the icons (kit 0.13.1).

## [0.10.0] - 2026-11-14

The suite's new look: **Material 3, tonal** (no more liquid glass).

- A **navigation rail**: each page an icon with its name under it; icons only in a narrow window.
- Soft tonal background, white cards with big round corners, filled text boxes, darker text, one filled button for the main action.
- Menus, lists and tooltips are solid; the "Glass look" and "See-through windows" settings are gone, and the app leaves GNOME Blur my Shell's list (smoother scrolling).

## [0.9.2] - 2026-11-14

- **Menus open where you click, at any interface size** (they used to drift up and left above 100 %, on Wayland).
- **The sidebar fits its title and page names**, and shows only icons while the window is narrow.

## [0.9.1] - 2026-11-09

- Smoother scrolling and window moves: the app only asks GNOME's Blur my Shell to blur behind its windows while they're see-through (with see-through off, that blur was redone on every frame for nothing). The glass header over scrolling pages is cheaper to draw.

## [0.9.0] - 2026-11-09

The suite's new shared look (one design system for every app, `suite-rs/design/tokens.json`):

- **Neutral greys** instead of blue-tinted backgrounds, sidebars and borders; indigo stays as the one accent colour.
- **Bigger, clearer text** on one type scale shared with the phone apps: body text 16 px, nothing smaller than 13 px;
  titles and buttons follow the same sizes everywhere (the Interface size setting still scales it all).
- The same corner radii and spacing in every app.

## [0.8.0] - 2026-11-09

Real transparency and corners that line up (suite-kit 0.10).

- **See-through windows**: where the desktop can blur what's behind a window, the main window and dialogs let it show
  through, like Windows Aero or macOS sidebars; cards stay solid. On Windows it's the system's Acrylic. On GNOME it
  needs the Blur my Shell extension (the app adds itself to its list). Switch it in Settings, Look.
- **Corners line up**: the sidebar, cards and the Settings list share one radius and one gap, and what's inside them is
  rounded to match, so the curves run side by side. The Settings header floats over the cards, as wide as them.
- The glass look's description in Settings says what it really does now.

## [0.7.0] - 2026-11-08

### Changed
- **Liquid glass done properly, the Apple way.** Backgrounds are plain again and content stays solid; the chrome is glass. Menus, drop-down lists and tooltips blur what's really under them, settings headers float over their cards and blur them as they scroll, and the sidebar floats as an inset panel. On Windows 11 the window shows the system's Mica behind the sidebar. The colour wash is gone.

## [0.6.0] - 2026-11-08

### Changed
- **A glass look on top of Material 3, with brighter colours:** frosted, see-through surfaces over a soft wash of colour. Settings turns it off; High contrast stays solid.
- **Settings is redone in the suite's new window:** sections on the left, cards of rows with switches, nothing cut off on a small screen. Every other window gets its title on top and a filled Save button.

## [0.5.0] - 2026-11-04

### Changed
- The icons are Material Symbols now: outlined, and filled for what is selected.

## [0.4.0] - 2026-11-04

### Changed
- A new look: Material 3 shapes and tonal colours, and the Manrope typeface. A flick on a trackpad now keeps gliding; a mouse wheel works as before.

## [0.3.6] - 2026-11-04

Fixed: changing the interface size and pressing Restart now works, and a button's menu opens exactly under the button (kit 0.5.3).

## [0.3.5] - 2026-10-27

Fixed: the compact text size now reaches labels, buttons, menus and lists too (the desktop theme was keeping them at the system's larger size), so the whole interface really is smaller.

## [0.3.4] - 2026-10-27

The interface is compact: smaller text (never above 9 pt), tighter spacing and smaller icons and panels, instead of the zoom the size setting used to apply. "Automatic" size is 100% again.

## [0.3.3] - 2026-10-26

The interface size set to Automatic is a compact 85% now (the shared toolkit's new standard; 80% and 90% are new choices). Larger sizes stay in Settings.

## [0.3.2] - 2026-10-26

- The interface size set to Automatic is the system's own size again (100%); the shared toolkit had made it 115%, which was too big. Larger sizes stay one choice away in Settings.

## [0.3.1] - 2026-10-26

- The look now comes from the suite's shared toolkit (Folio's comfortable palette is the suite's now); no visible change.

## [0.3.0] - 2026-10-20
- Access files are now opened and edited *in place*, no conversion: open an `.accdb` / `.mdb`
  (or create a new `.accdb` from New database) and every edit, new row, delete and undo goes
  straight into the file. Add fields, tables and links; Folio's own saved queries, forms and
  reports are kept inside the file in a hidden table. A safety copy
  (`name.folio-backup.accdb`) is made before the first change, and files that are open in
  Microsoft Access are never touched. Existing fields and tables can't be renamed, retyped or
  deleted from Folio (the Access library can't do that); converting to `.folio` is still there.

## [0.2.0] - 2026-10-20
- Currency: a real "Currency" field type (€, $, £, CHF, ₽, ¥, zł) shown as money in the datasheet,
  forms, query results and reports, and typed the way people write it (`1.234,50`, `€ 12,50`).
  Access currency columns and CSV amounts with a currency sign become money fields.
- Access import: relationships the file never declared are inferred from column names and data
  (`ID_Negozio` → `Negozi`, `CF` → `Persone`).
- A more comfortable datasheet: Enter moves down, columns fit their contents and remember their
  width, Ctrl+wheel / Ctrl+± zoom, tooltips for cut-off text, sum and average of the selected
  numbers, dates in the local style, and the cursor stays put when a value changes.
- Easier to see: larger default text and "Automatic" size (115%, up to 200%), darker text and
  firmer borders, bold column headers, and a High contrast option in Settings.

## [0.1.0] - 2026-10-20
- First release: tables in a datasheet (typed columns, lookups, search, sort, undo), a table
  designer, visual queries with live SQL, forms, grouped reports with PDF export, a
  relationships diagram, and CSV import/export. Everything lives in one SQLite file.
- Microsoft Access: open `.accdb` / `.mdb` files (tables, rows, keys, relationships) and export
  your database to a new `.accdb`, through a bundled Jackcess helper.
