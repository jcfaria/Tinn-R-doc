# Tinn-R documentation

[![License: MPL 2.0](https://img.shields.io/badge/License-MPL_2.0-brightgreen.svg)](https://www.mozilla.org/MPL/2.0/)
[![Site](https://img.shields.io/badge/site-tinn--r.org-1e3a5f.svg)](https://tinn-r.org/en/)
[![Editor](https://img.shields.io/badge/editor-github.com%2Fjcfaria%2FTinn--R-c45c26.svg)](https://github.com/jcfaria/Tinn-R)

**SPDX-License-Identifier:** [MPL-2.0](https://spdx.org/licenses/MPL-2.0.html)

Two document rivers, one editor.

For twenty years the Tinn-R User Guide was a **LaTeX book** — covers, figures, memoir class, a PDF thick enough to intimidate a Monday morning. That book still lives here. Beside it there is now a **Markdown guide**: short pages, almost no screenshots, written to *do the job* (send a line to R, recover a broken ini folder, find what changed in 2024). HTML is what the application help will point to. The PDF remains the fossil record.

Tinn is not Notepad. This repo is not a changelog with a cover glued on.

- Project site: [https://tinn-r.org/en/](https://tinn-r.org/en/)
- Application: [https://github.com/jcfaria/Tinn-R](https://github.com/jcfaria/Tinn-R)
- Internal rules: [`w_todo/GUIDELINES.md`](w_todo/GUIDELINES.md)

---

## Map of the house

```
markdown/     living User Guide (HTML)
latex/        historical User Guide + eBook (TeX, covers, Editus, PDFs)
scripts/      Pandoc build + loopback server
w_todo/       project guidelines
site/         generated HTML — do not edit; not committed
```

| You want to… | Go here |
|--------------|---------|
| Change what users read on the web | `markdown/` |
| Compile the printed book | `latex/User_guide.tex`, `latex/Ebook.tex` |
| Preview HTML on this machine | `scripts/serve.ps1` → [http://127.0.0.1:8080/](http://127.0.0.1:8080/) |
| Argue about scope | `w_todo/` |

The web guide keeps chapters short: Overview, Basics, Updater, Working, Differences, Projects, Regular expressions, Spell, Tips, **History** (Stone Age, Bronze Age, Modern Age), and short **News** (one file per year). Menu and shortcut encyclopedias stay in the LaTeX tree on purpose.

Production HTML will sit on Hostinger next to the Joomla site at tinn-r.org.

---

## Local HTML

Needs [Pandoc](https://pandoc.org/) 3.x and Python 3.

```powershell
winget install --id JohnMacFarlane.Pandoc -e
.\scripts\build.ps1
.\scripts\serve.ps1
```

Open [http://127.0.0.1:8080/](http://127.0.0.1:8080/).

Patches are welcome: fix a task that users actually perform, not a screenshot of a toolbar that will move next month.

---

## Author / Maintainer

Started and maintained by:

**Faria, J. C.**  
Universidade Estadual de Santa Cruz — UESC  
Departamento de Ciências Exatas — DCEX  
Ilhéus — Bahia — Brazil

The LaTeX book also names Philippe Grosjean, Enio Galinkin Jelihovschi, Ricardo Pietrobon, Philipe Silva Farias, Philiphe Alexandre Ribeiro Kramer, and Balthazar Mattos Farnese. Those credits stay on that volume.

---

## License

**Mozilla Public License 2.0 (MPL-2.0)** — see [`LICENSE`](LICENSE).

That is the license of **this documentation repository** and of the **Tinn-R application** in the RX tree (clone `Tinn-R_D` / [Tinn-R_RX](https://github.com/jcfaria/Tinn-R_RX)): **TTextEditor** (MIT) replaced **TSynEdit**, logged **MPL-2.0** on 11 August 2026 in `Tinn-R/w_doc_news/news.txt`. The website [tinn-r.org](https://tinn-r.org/en/) will show the same terms. Do not treat the old GPL PDF appendix as current law.

Recent product news for the HTML guide is **curated** from that `news.txt`, not copied wholesale. See [`markdown/news/2026.md`](markdown/news/2026.md).
