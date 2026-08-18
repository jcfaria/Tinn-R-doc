---
title: Differences
id: differences
---

# Differences

Compare two text files side by side, or scan two folders and open the changed pairs. Use this when you want to see what changed between two scripts (or two folders), then copy blocks across. **Tools → Differences**.

In the app, Help on this window opens a local Markdown file in the editor. This page is the User Guide dest for the same work.

## File view {#file-view}

Open two files, compare, and walk the changed blocks in two panes.

| Action | Menu | Shortcut |
|--------|------|----------|
| Open file 1 | File → Open file 1… | Ctrl+1 |
| Open file 2 | File → Open file 2… | Ctrl+2 |
| Compare | Actions → Compare | F9 |
| Next difference | Actions → Next difference | F3 |
| Previous difference | Actions → Previous difference | Shift+F3 |
| Copy block to right | Edit → Copy block to right | — |
| Copy block to left | Edit → Copy block to left | — |
| Find | Edit → Find… | Ctrl+F |
| Undo / Redo | Edit | Ctrl+Z / Ctrl+Y |
| Save file 1 or 2 | File → Save file 1… / Save file 2… | — |
| Save report | File → Save report… | — |
| Exit | File → Exit | — |

**Options (file view)**

- **Ignore blanks** — treat lines that differ only in whitespace as equal.
- **Ignore case** — case-insensitive line compare.
- **Show differences only** — hide unchanged lines.
- **Horizontal split** — stack the panes (default is side by side).
- **Highlight colors** — colors for added, modified, and deleted lines.

You can edit either pane in place, then save or copy blocks between sides.

Pass two file paths on the command line to open and compare them at startup.

## Folder view {#folder-view}

**File → Folder view** toggles folder mode (same command returns to file view).

| Action | How |
|--------|-----|
| Open folder 1 / 2 | File → Open file 1… / Open file 2… (the labels change to folders) |
| Compare | Actions → Compare |
| Open a changed pair | Double-click a row in either grid |

Added, deleted, and modified entries are color-coded. Double-click opens that pair in **file view** and runs Compare.

Ignore blanks/case, diffs-only, next/prev, and save report apply in **file view** only.

## Settings {#settings}

Window size, colors, ignore options, split direction, and folder/file mode are stored in `Tinn.ini` under `[Diff Options]`.

## Engine {#engine}

The compare engine is **TDiff** (Angus Johnson freeware terms; updated by Rickard Johansson). The Differences window, editor panes, and folder grids are part of Tinn-R (**MPL-2.0**). Do not redistribute the engine without keeping the upstream copyright notice.
