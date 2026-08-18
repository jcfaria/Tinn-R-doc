# Checklist

## v1 (this drop)

- [x] Split the repo into `latex/` and `markdown/`
- [x] Record guidelines in `w_todo/`
- [x] Install Pandoc (CLI)
- [x] Useful chapters: Overview, Basics, Working, Projects, Regular expressions, Spell, Tips
- [x] History (Stone Age, Bronze Age, Modern Age)
- [x] Growing News (index + short 2024 + short 2026 from Tinn-R_D)
- [x] English (United States) only in the User Guide
- [x] No screenshots; no menu chapter
- [x] CSS + HTML template
- [x] `scripts/build.ps1` and `scripts/serve.ps1`
- [x] Preview at `http://127.0.0.1:8080`

## Next

- [ ] Re-read `Tinn-R_D/Tinn-R/w_doc_news/news.txt` before any new News slice
- [x] Convert `WhatIsNew_*.tex` years (2023 → 2004) — curated user pages; skip 2011/2017 (no source). Index lists every published year; each year links from `news/index.md`
- [x] History Year column links to News (`news/YYYY.md`) when the year page exists
- [x] History Year table includes 2026 (News link; **10.0.1.1** official next release, owner-confirmed; living total 239)
- [x] News archive correction pass (facts/structure/jargon; not fluency) — index↔md↔build.ps1; 2011/2017 gap note; jargon/appendix/IPC/PCRE bullets fixed; build OK
- [x] Projects page (three levels; not a disk tree; graphic mirrors `.tps`)
- [x] Regular expressions pocket card (Find `\1`–`\9`, Replace `$1`–`$9`)
- [x] Spell: Hunspell drop-in `.aff`/`.dic`, no installer
- [x] Help-map UG dests (2026-08-18 inventory): gaps filled in markdown — Differences page; SQLite/Merge; Application options; Highlighters; R Card; unified S/K/H; Comments; Contents TOC; About; Open URL; Recognized words; File conversion; Results; R explorer / Working dir. Inventory file: `w_todo/UG-help-map-2026-08-18.txt`
- [x] Updater page (`updater.html`) — every dialog control; Help dest planned as that URL; app Help button still a stub
- [ ] App-side: Help still opens PDF (`pOpen_UserGuidePDF` in Tinn-R). Point those actions at `https://tinn-r.org/en/ug/…` (this repo does not change Delphi). `actKeystrokes_Editor_Help` has no OnExecute (dead toolbar Help). Updater `bbHelp` is a stub (no URL yet).
- [x] Hostinger folder next to Joomla — procedure in `w_update/LEC-update-UG.txt` (public URL `https://tinn-r.org/en/ug/`, physical `public_html/ug/`). First FTP upload is LEC’s.
- [ ] Optional: mine default hotkeys from `Tinn-R_D` (not in the main guide)
- [ ] Decide: freeze the LaTeX PDF, grave fixes only, or retire it
