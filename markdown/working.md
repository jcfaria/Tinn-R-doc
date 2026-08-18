---
title: Working with Tinn-R
id: working
---

# Working with Tinn-R

Daily work is: **open a script → send pieces to R → read the answer**.

## Connect

On the R toolbar you start **Rterm**, the separate **R window** (`Rgui.exe`), **Rscript** jobs, and optional **Host** (`R.dll`). All four can run **at the same time**, independently. Mark *Default* so the send commands know where to go. You can stop Rterm without stopping Host. Always start them from Tinn-R. Drag Term's title bar to dock left, right, or bottom.

Open **Tools** with `Ctrl+F8` and dock it if you use projects, R explorer, mirrors, or merge from an old backup.

## Send code

The R toolbar can send: the whole file, a selection, many lines, **one line**, or from here to the end of the file (and Sweave/knitr when you need them).

**Send line** is the everyday loop. Bind it to a hotkey under **Options → Shortcuts**. The status bar can turn hotkeys on and off.

Do not hold send-line to dump a whole file. Send a selection, the file, or **Smart Send** (a whole `if`, a function, a ggplot). If **Advance the cursor** is off, the caret stays where you left it.

## Term: IO and LOG

Term is two editor panes, not a plain console.

| Pane | Role |
|------|------|
| **IO** | You type and you see the code you sent. Copy, find, bookmarks, snippets, and column selection work here as in the script. |
| **LOG** | Warnings and errors land here so IO stays readable. |

**Rterm** is friendlier for writing. The separate R window is better when the job is bulk compute, not a conversation.

Gestures that save time in **IO** (focus must be in Term):

- Put the caret on an earlier line and send it again (**Ctrl+Enter** is the usual binding).
- Walk the command history with **Alt+Up** / **Alt+Down** (the list wraps around and is limited in length).
- If wrapped output looks ugly, set `options(width=…)` in R to match your Term width. To keep that width every session, put a lasting value in R’s `Rprofile.site`.

Dock Term with its title bar (left, right, or bottom). **Ctrl+F9** toggles Term if it vanished; **Ctrl+F8** does the same for Tools — see [Tips](tips.md).

## Selection modes

The status-bar box **smNormal** switches **line** or **column** selection. Column mode grabs a vertical strip without taking whole lines. Holding **Alt** while dragging with the mouse also selects a column.

## Bookmarks

In a long script, set numbered **bookmarks** in the gutter and jump back instead of scrolling. Use the Marks menu or the keystrokes under **Options → Shortcuts** (commonly **Ctrl+Shift+digit** to set or clear, **Ctrl+digit** to jump). The same marks work in Term IO. Block marks (a selected range) are available from the Marks menu when you need to send a whole chunk later.

## Snippets

**Snippets** (once called Completion) expand a short **trigger** into a stored fragment — any language, not only R.

1. Open **Tools → Snippets** (`Ctrl+F8`) to browse or edit the list (group, function text, trigger).
2. In the editor (or IO), type the trigger (for example `rn` for a shipped `rnorm` sample) and expand it (**Insert → Snippets**, or the shortcut bound under **Options → Shortcuts** — often **Ctrl+J**).
3. After an upgrade, **Merge** brings an old custom list forward instead of typing it again.

## Projects

See [Projects](projects.md). A Tinn-R project is **not** the Windows folder tree. **Windows expl.** and **Work expl.** walk the disk. A **project** gathers scattered files into **three levels** (project → group → file). The graphic tree **mirrors** the `.tps` text.

## Find and replace

Tick **Regular Expression** in the find dialog only when Search is a pattern, not a literal. IO and the script share that engine. Pocket card: [Regular expressions](regex.md) (`\1` in Search, `$1` in Replace).

## A few Tools pages

- **R / Working dir** — see and set R's folder; keep favorites.
- **R explorer** — objects in the session, with a short help hint.
- **Snippets** — see above; **Merge** after upgrades.
- **AI** — generate, fix, or optimize scripts, then **Ins** into the editor or **R** to run. Optional; see [News 2026](news/2026.md).

When in doubt: **send one line**, read IO/LOG, repeat.
