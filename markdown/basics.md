---
title: Basics
id: basics
---

# Basics

Setup that still matters. Very old installs (Tinn-R 2.x and hand-edited `Rprofile.site`) belong in [History](history.md), not here.

## Uninstall, then install

- Always uninstall the previous Tinn-R with **its own** uninstaller before a new version.
- Your settings folder is **not** removed. That is on purpose. See the path under **Help → Ini files (path information)**.
- Delete that folder only if you want a factory reset. Back it up first if you care about custom snippets and colors.

Spell dictionaries are extra files in a `spell` folder, not something Setup.exe asks about. See [Spell](spell.md).

## Make the R window use SDI

Tinn-R works with the R window only in **SDI** (not MDI). Pick one way:

1. In R: **Edit → GUI preferences…** → set SDI → **Save**, then **OK**, then restart R.
2. Or add `--sdi` at the end of a shortcut to `Rgui.exe`.

Start that R window **from Tinn-R**.

## Mirror

`Ctrl+F8` → **R / Mirrors** → nearest CRAN mirror → hourglass. Package install and upgrades inside Tinn-R will use it.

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

## Feedback

Email [José Cláudio Faria](mailto:joseclaudio.faria@gmail.com). A useful report has: Tinn-R version, Windows version, language, R version, which R you used (Rterm, Rgui, Rscript, Host), and **Tools → Results → Ini log**.
