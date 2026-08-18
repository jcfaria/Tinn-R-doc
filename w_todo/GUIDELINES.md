# Project guidelines — Tinn-R User Guide

Master document. Decisions: [DECISIONS.md](DECISIONS.md). Working list: [CHECKLIST.md](CHECKLIST.md).

The **user-facing documentation** (`markdown/`, generated HTML, GitHub `README.md`) is **English (United States) only**. Do not mix in Portuguese labels, era names, or UI glosses.

## Two tracks

| Folder | Role |
|--------|------|
| `latex/` | Historical book (User Guide + eBook). Not the source of the web guide. |
| `markdown/` | Living User Guide. HTML is built from here. |
| `site/` | Generated HTML. Do not edit by hand. Local preview and later Hostinger deploy. |
| `scripts/` | Pandoc build and loopback server. |

## Goals

1. **Modernize the User Guide** — from a LaTeX/PDF book to an HTML lookup manual.
2. **Reuse the LaTeX base** — extract with Pandoc, then rewrite in Markdown. The published text is curated, not a dump.
3. **Cut figures** — screenshots only when a sentence cannot teach the gesture. The UI moves too often to catalog it in pictures.
4. **History chapter** — three reading ages: **Stone Age**, **Bronze Age**, **Modern Age**. The **public release register** (academic evidence of time on the project) is split under those ages, not published as one monolithic list. News is still the short “what changed for you.”
5. **Usefulness, not a feature catalog** — the guide teaches work. Menu lists are not the spine.
6. **HTML hosting** — static files on the shared Hostinger account, next to the Joomla site (`https://tinn-r.org/`).
7. **Fast lookup** — short chapters, stable anchors, sidebar, in-page search.
8. **Menus and shortcuts** — drop the menu encyclopedia. Default hotkeys, if they return, are mined from the app repo (`Tinn-R_D`), not copied from LaTeX.
9. **News grows, but stays a *user* chapter** — one file per year in `markdown/news/YYYY.md`. The index lists only published years. Source for recent work: `Tinn-R_D` `Tinn-R/w_doc_news/news.txt`. Write enough to **honor the work** (editor, Tools, SQLite, Smart Send, four R engines, Delphi 13 Florence). Do not paste the lab log (no unit names, no CMPW, no compiler warnings). Close with: the best way to see it is to use it.
10. **App Help → HTML** — stable chapter URLs (and anchors). Tinn-R Help points there, not at a PDF.

## Visual (HTML guide)

Header chrome matches the Tinn-R app title bar (owner screenshot): `#ffa726`, circular logo, white wordmark. Do not darken that bar for WCAG; keep contrast rules on body text and content links.

## Audience

A Windows user who needs to *do something* with R in Tinn-R (send code, set R up, recover from a bad session, see what changed). Not a changelog reader and not a coffee-table book.

## Cut lines (stay out of the main guide)

- An inventory of every menu item
- A full shortcut table (until automatic mining exists)
- Screenshots of the current skin “for illustration”
- Bug diaries in the middle of how-to pages
- The lab log in News (`Tinn-R_D` `news.txt` is not the guide)
