---
title: Tips for efficient use
id: tips
---

# Tips for efficient use

Short habits that save time after the first install. If you have one that still works after the next update, send it to the [project leader](mailto:joseclaudio.faria@gmail.com).

## After install

1. Pick a CRAN mirror (package download site): `Ctrl+F8` → **R / Mirrors**.
2. Connect **Rterm** (screen icon) for writing; keep the R window for heavy jobs.
3. Dock Term and Tools so send, read, and explore do not fight for the same strip of pixels.
4. Bind **send line** to a key you can hit without looking (**Options → Shortcuts / keystrokes / hotkeys**). One map: [Working → S/K/H](working.md#skh).
5. If you write in more than one language, drop a Hunspell pair into `spell\` — [Spell](spell.md). There is no dictionary installer.

## When a pane “disappears”

You probably toggled it. Toggle again:

| Keys | What |
|------|------|
| `Ctrl+F8` | Tools |
| `Ctrl+F9` | Term |
| `Ctrl+Alt+V` | Main editor / R bars |

You can also turn hotkeys on and off from the **status bar**. If the whole app feels broken, see below — do not reinstall first.

## When it feels broken

Uninstalling Tinn-R or R is not the first fix. Settings live in a folder (**Help → Ini files**), not in the registry. Close Tinn-R, **rename** that folder, start again.

If you file a bug: Tinn-R version, Windows version, language, R version, which R you used, plus **Tools → Results → Ini log** — [Feedback](basics.md#feedback).

## Term is also an editor

Bookmarks, column selection, snippets, and find work in **IO**. Resend an earlier line, jump with a mark, copy a clean block, send it again. Details: [Working](working.md).

## Long files

- **Split** the editor (**View → Split**, horizontal or vertical): two views of the same buffer; edits stay in sync.
- **Bookmarks** in the gutter beat endless scrolling — [Working](working.md#bookmarks).
- Two monitors help: script on one, Term or the R window on the other.

## Wrap a selection in brackets

Select text, then type `(`, `[`, `{`, `'`, or `"`. Tinn-R places the pair around the selection (editor and Term). Handy when you typed the inside of `sum(…)` or `cat("…")` first.

## Upgrade without losing snippets

After an upgrade, open **Snippets** (and the other [database](working.md#data-store) tables you customized) and use **Merge** so your old rows come back. How to expand a trigger: [Working](working.md#snippets).

## What not to do

- Install a new version on top of an old one without uninstalling.
- Hold send-line to feed hundreds of lines.
- The layout of toolbars moves between versions; sending code does not — do not wait for a screenshot of every bar.
