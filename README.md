# Folio

A friendlier take on the desktop database, in the spirit of [Quire](../quire) and
[Ligature](../ligature): tables, queries, forms and reports in one file you can keep.

Since 0.13 the app is written in Rust in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/folio`); this
repository holds its packaging, the Access helper (`java/`) and releases, and the Python version (frozen at 0.12) in `folio/`.

- **Tables** in a spreadsheet-like datasheet: typed columns, links shown by name with a
  drop-down, search, sort, filter by value, and undo/redo for every edit. A designer for fields,
  keys, required/unique/default values and links. CSV import (types guessed) and export.
- **Queries** built by ticking fields and typing criteria (`>= 10`, `between 1 and 9`,
  `like "A*"`, `"Rome" or "Milan"`, totals and grouping), with the SQL shown live and editable.
- **Forms**: one record at a time, laid out in 1–3 columns.
- **Reports**: grouped, sorted and totalled; preview, print or export to PDF.
- **Relationships** diagram you can rearrange and edit.
- **Access files**: open, edit and create `.accdb` / `.mdb` files *in place* (no conversion), or
  convert them to and from Folio files (see `docs/access.md`).
- Your data lives in a plain **SQLite** file (`.folio`, or any `.db` / `.sqlite`), so nothing
  is locked in. Every change is saved at once.

English, Italian and Russian. Light and dark. GPL-3.0-or-later.

## Run from source

Folio is written in Rust. The code lives in [suite-rs](https://github.com/Quezka/suite-rs) (`crates/folio`), with the
rest of the suite; this repository holds the release builds, which CI makes from the suite-rs commit in
`suite-rs.ref`, and the frozen Python version in `folio/`, kept only as the reference for file compatibility.

```sh
git clone https://github.com/Quezka/suite-rs && cd suite-rs
cargo run --release -p folio -- --demo
cargo test -p folio
```

Releases (Linux `.deb`, Windows setup) are on the [releases page](https://github.com/Quezka/folio/releases), or
install and update Folio with Quay.

