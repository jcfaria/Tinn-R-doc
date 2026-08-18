# Decisions (v1)

Taken to unblock the first loopback edition. Revisable, but do not reopen without a reason.

## Repository layout

Keep **latex** (legacy, still compilable) and **markdown** (living source) apart. Relative `\input{./sub/...}` and `\usepackage{./sty/...}` stay valid *inside* `latex/`.

## LaTeX → Markdown

- **Pandoc 3.x** on the CLI (`winget install --id JohnMacFarlane.Pandoc -e`).
- Pandoc extracts text; the published page is rewritten around a task.
- Do not publish an automatic dump of menus (`a_fourMenuDescription`) or shortcuts (`two_shortcuts`).

## Figures

v1 rule: **no screenshots in HTML**. Later exceptions need a one-line reason (“this gesture cannot be said in a sentence”).

## History — three ages

| Age | Reading cut (v1) |
|-----|------------------|
| Stone Age | Tinn (Notepad) and the birth of Tinn-R (~2004–2006): clipboard, many versions, editor + Rgui. |
| Bronze Age | Mature GUI: Rterm / IO / LOG, Tools, projects, hotkeys, long Delphi 2007 years (~2007–2023). |
| Modern Age | Current Windows toolchain, Markdown/HTML guide, app Help pointing at the web (2024–). |

Dates are reading marks, not release-engineering borders. These names are **English only** in the User Guide.

## News

- One file `markdown/news/YYYY.md` per calendar year.
- `news/index.md` lists only years that already have a page.
- A user chapter, not a lab dump. 2026+ from `Tinn-R_D` `w_doc_news/news.txt`. Honor the work; invite the user to discover the rest by using the program.
- Historical years (2004–2024) are a **passive archive**: curated rewrites from `latex/sub/WhatIsNew_YYYY.tex`, short enough to feel the year — not a dump, not a second History. No pages for years without a WhatIsNew source (2011, 2017).
- History’s public-register **Year** column links each year to `news/YYYY.md` when that page exists (ledger stays on History; the year narrative stays on News).
- **2026** is in that Year table (link to News). Owner confirmed **10.0.1.1** as the official next release (closes the lab-files disagreement: `10.0.1.1` vs installer `9.0.5.1`). Living running total **239** (appendix **238** through 2024 + one public version).

## Local HTML

- Build: `scripts/build.ps1` (Pandoc + CSS).
- Preview: `scripts/serve.ps1` → `http://127.0.0.1:8080`
- Package for Hostinger: `scripts/pack.ps1` → `w_update/packages/tinn-r-ug-YYYY-MM-DD.zip` (gitignored).
- `site/` is generated (gitignored).
- Guide CSS tuned to the tinn-r.org Materialize palette (orange / Roboto / grey), without cloning the marketing chrome.
- Header chrome follows the Tinn-R **app title bar** (owner screenshot): solid `#ffa726`, circular logo, white “Tinn-R” wordmark. That bright orange is an explicit exception to WCAG on the bar; body text and content links stay darkened.

## App Help (URL contract)

Stable paths relative to the HTML guide root:

| Theme | Page |
|-------|------|
| Overview | `overview.html` (`#about`, `#what-is-new`) |
| Start / setup | `basics.html` (`#mirror`, `#application-options`, `#feedback`) |
| Check for update | `updater.html` (`#versions`, `#update`, `#download`, `#install`, `#help`) |
| Send code / Term | `working.html` |
| Differences (file/folder compare) | `differences.html` |
| Projects | `projects.html` |
| Regular expressions | `regex.html` (`#contents-toc` for the file-outline table) |
| Spell / Hunspell dictionaries | `spell.html` (`#recognized-words`) |
| Efficient use | `tips.html` |
| History | `history.html` |
| News | `news/index.html` |

Working-page anchors used as Help dests (F1 / dialog Help): `#skh`, `#shortcuts`, `#keystrokes`, `#hotkeys`, `#hotkeys-send`, `#hotkeys-control`, `#hotkeys-custom`, `#skh-manager`, `#data-store`, `#highlighters`, `#comments-table`, `#r-card`, `#open-url`, `#file-conversion`, `#r-explorer`, `#working-dir`, `#results`, `#snippets`, `#a-few-tools-pages`, `#send-code`. `#mirror` stays on `basics.html`.

You may add anchors later. Do not reuse old PDF slugs (`#basic_configuration`) as the new contract.

**App wiring (2026-08-18):** the HTML dests above exist in this repo. Tinn-R still calls `pOpen_UserGuidePDF` (local `User_guide.pdf`, named dest). Switching Help to these URLs is a Tinn-R source change, not a doc-repo change. Diff Help already opens `Tinn-R_differences.md` locally; the UG copy is `differences.html`.

**Updater (2026-08-18):** UG topic added (`updater.html`). The app Help button on that dialog is a stub — dest planned as `https://tinn-r.org/en/ug/updater.html`; not wired in Tinn-R yet. Do not invent the URL in the Delphi source from this repo.

Public base (v1, Hostinger, beside Joomla — not a Joomla article): `https://tinn-r.org/en/ug/`  
Example: Overview → `https://tinn-r.org/en/ug/overview.html`

## Hostinger / Joomla (static guide)

- The HTML guide is **not** a Joomla article or component. Joomla does not edit it.
- **Public URL (v1):** `https://tinn-r.org/en/ug/`
- **Physical folder:** `public_html/ug/` — do **not** create `public_html/en/` (that would intercept Joomla’s English SEF prefix and can break `https://tinn-r.org/en/`).
- Root `.htaccess` maps `/en/ug/` → `ug/`. Ops manual: `w_update/LEC-update-UG.txt`.

## Shortcuts

Out of v1. Future extraction from the local `Tinn-R_D` clone, not from the LaTeX shortcut chapter.

## License

- **This documentation repository:** MPL-2.0 (`LICENSE`).
- **Tinn-R application (RX tree / clone `Tinn-R_D`):** **MPL-2.0** since **2026-08-11** (`w_doc_news/news.txt`). Reason: **TTextEditor** (MIT) replaced **TSynEdit**. About still lists SynEdit as Legacy. Third-party trees keep vendor licenses. The GPL appendix in the LaTeX book is an archive. Current terms: [tinn-r.org](https://tinn-r.org/en/).

## App news source

Local clone: `Documents\Github\Tinn-R_D`. Log: `Tinn-R/w_doc_news/news.txt`. In HTML: a few bullets per year, user gestures only.

## Language

User-facing text is **English (United States)** only: `markdown/`, generated HTML, root `README.md`. Internal ops notes in `w_todo/` follow the same language.
