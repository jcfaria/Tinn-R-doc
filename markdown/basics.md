---
title: Basics
id: basics
---

# Basics

This chapter is the setup you still do: install Tinn-R, point it at R, and pick a package download site. Very old installs (Tinn-R 2.x and hand-edited `Rprofile.site`) belong in [History](history.md), not here.

## Uninstall, then install

- Always uninstall the previous Tinn-R with **its own** uninstaller before a new version.
- Your settings folder is **not** removed. That is on purpose. See the path under **Help → Ini files (path information)**.
- Delete that folder only if you want a factory reset. Back it up first if you care about custom snippets (stored text expansions) and colors.
- To see whether a newer build (or only a **Smart Send** pack) is on the site: **Help → Check for update**. Each control: [Updater](updater.md).

Spell dictionaries are extra files in a `spell` folder, not something Setup.exe asks about. See [Spell](spell.md).

## Make the R window use SDI

When you use R’s own window (`Rgui.exe`), Tinn-R expects **SDI**: one document per window. The older **MDI** layout (several documents inside one R frame) is not supported. Pick one way:

1. In R: **Edit → GUI preferences…** → set SDI → **Save**, then **OK**, then restart R.
2. Or add `--sdi` at the end of a shortcut to `Rgui.exe`.

Start that R window **from Tinn-R**.

## Mirror {#mirror}

A **CRAN mirror** is a nearby copy of the Comprehensive R Archive Network — the servers that hold R packages. Pick one close to you so installs are faster. `Ctrl+F8` → **R / Mirrors** → choose a mirror → click the hourglass to apply. Package install and upgrades inside Tinn-R will use it.

## If R is not found

Install R from [CRAN](https://cran.r-project.org/) separately. In Tinn-R, **Options → Application → R → Path** points at the `Rgui.exe` / `Rterm.exe` you want. Always start those engines **from Tinn-R**, not from a random desktop shortcut.

## Open `.R` by double-click

Register Tinn-R as the default program for `.R` (installer option, or Windows **Open with → Choose another app** once and leave Always selected). Then File Explorer opens scripts in Tinn-R.

## Move preferences to another PC

Settings are **not** in the Windows registry.

| Build | What to copy |
|-------|----------------|
| Installed | The folder shown under **Help → Ini files (path information)** |
| Portable | The `app_data` folder next to the portable executable |

Paste that folder into the matching place on the other machine (or keep the whole portable tree on a USB stick or via cloud sync). Spell dictionaries under `spell\` travel the same way — see [Spell](spell.md).

## If Tinn-R misbehaves

Close Tinn-R, **rename** the settings folder (**Help → Ini files**), start again. Tinn-R recreates it. That is the first fix — not uninstalling R.

## Application options {#application-options}

**Options → Application** is the tree of preferences (not a second copy of every toolbar). Open it when a default is wrong; you do not need to visit every page before you work.

The tree groups as:

| Branch | What it is for |
|--------|----------------|
| **Main → General** | History (files, searches), save/startup behavior, comment-language detection, **computational synchronization (delay)**, silent reload of files changed on disk, snippet insertion after a trigger (expand a short trigger into stored text) |
| **Main → Appearance** | Application colors (long sessions: darker background, lighter text), window transparency |
| **Main → Reserved keys** | Keys reserved for snippets, R history, completion, and similar — so they are not stolen by a shortcut |
| **Main → Files (extensions)** | Which extensions Tinn-R treats as known types |
| **Main → View** | **Restore** Tools/Term/toolbar layout to the factory dock. Leave it off once you have a layout you like. Enable float for Tools and Rterm if you want undocked panes |
| **Editor → Display** | Edge column (default 80; `0` or negative hides the line), edge color, tab width, extra line spacing, font, gutter (line numbers, color, autosize) |
| **Editor → Advanced** | Indent, drag-and-drop, Alt+column, tabs vs spaces, trim trailing spaces, scroll-past-EOL, caret shape, wrap, minimap / folding / ruler / line state (editor extras) |
| **Editor → Encoding / EOL** | Defaults for new files and UTF-8 handling |
| **R** | Installed copies, **Path** to `Rgui.exe` / `Rterm.exe` (latest vs a chosen build; 64-bit), Term (including “try to find errors in the editor” — then **F3**), Rgui options, package helpers (library, formatR, knitr, …) |
| **Processing** | Paths and options for [Deplate / Pandoc / txt2tags](working.md#file-conversion) and LaTeX DVI/PDF viewers |

**Computational synchronization (delay)** is a short wait Tinn-R inserts when a step depends on R, a converter, or a compiler finishing. The useful value depends on your machine and habits. Try **50 ms**; if a send or a convert skips a beat, raise it until it is stable. The factory **100 ms** is a safe default, not a magic number.

**Highlighters (settings)** is a separate dialog for language colors — [Working → Highlighters](working.md#highlighters). Key bindings: [Working → S/K/H](working.md#skh).

## Feedback {#feedback}

Email [José Cláudio Faria](mailto:joseclaudio.faria@gmail.com). A useful report has: Tinn-R version, Windows version, language, R version, which R you used (Rterm, Rgui, Rscript, Host), and **Tools → Results → Ini log**.

**Ini log** lists executable and data paths, whether required folders and files were found, and the state of the data store at startup. Copy the page (select, copy) into the mail. **Tools → Results → Search** is the hit list from Search in files, not the bug log. More: [Working → Results](working.md#results).
