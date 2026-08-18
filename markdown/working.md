---
title: Working with Tinn-R
id: working
---

# Working with Tinn-R

Daily work is: **open a script → send pieces to R → read the answer**. This chapter is the desk: connect R, send code, read Term, and use the Tools tables.

## Connect

The R toolbar starts the interpreters. You can run **Rterm** (everyday session inside Tinn-R), the separate **R window** (`Rgui.exe`), **Rscript** jobs, and optional **Host** (`R.dll`) **at the same time**, independently. Mark *Default* so send commands know where to go. You can stop Rterm without stopping Host. Always start them from Tinn-R. Drag Term's title bar to dock left, right, or bottom.

**Tools** (`Ctrl+F8`) is the side pane for projects, R explorer, mirrors, snippets, and merging an old backup after an upgrade. Dock it if you use those pages.

## Send code {#send-code}

The R toolbar can send: the whole file, a selection, many lines, **one line**, or from here to the end of the file (and Sweave/knitr when you need them).

**Send line** is the everyday loop. Bind it to a hotkey under **Options → Shortcuts**. The status bar can turn hotkeys on and off.

Do not hold send-line to dump a whole file. Send a selection, the file, or **Smart Send** (a whole `if`, a function, a ggplot — one complete statement). If **Advance the cursor** is off, the caret stays where you left it.

## Term: IO and LOG

**Term** is R inside Tinn-R: two editor panes, not a plain console.

| Pane | Role |
|------|------|
| **IO** | You type and you see the code you sent. Copy, find, bookmarks, snippets, and column selection work here as in the script. |
| **LOG** | Warnings and errors land here so IO stays readable. |

**Rterm** is friendlier for writing. The separate R window is better when the job is bulk compute, not a conversation.

Gestures that save time in **IO** (focus must be in Term):

- Put the caret on an earlier line and send it again (**Ctrl+Enter** is the usual binding).
- Walk the command history with **Alt+Up** / **Alt+Down** (the list wraps around and is limited in length).
- If wrapped output looks ugly, set `options(width=…)` in R to match your Term width. To keep that width every session, set it in R’s own `Rprofile.site` (R’s per-machine startup file). That is ordinary R configuration, not the old Tinn-R install ritual in [History](history.md).

Dock Term with its title bar (left, right, or bottom). **Ctrl+F9** toggles Term if it vanished; **Ctrl+F8** does the same for Tools — see [Tips](tips.md).

## Selection modes

The status-bar box **smNormal** switches **line** or **column** selection. Column mode grabs a vertical strip without taking whole lines. Holding **Alt** while dragging with the mouse also selects a column.

## Bookmarks

In a long script, set numbered **bookmarks** in the gutter and jump back instead of scrolling. Use the Marks menu or the keystrokes under **Options → Shortcuts** (commonly **Ctrl+Shift+digit** to set or clear, **Ctrl+digit** to jump). The same marks work in Term IO. Block marks (a selected range) are available from the Marks menu when you need to send a whole chunk later.

## Snippets {#snippets}

**Snippets** (once called Completion) expand a short **trigger** into a stored fragment — any language, not only R.

1. Open **Tools → Snippets** (`Ctrl+F8`) to browse or edit the list (group, function text, trigger).
2. In the editor (or IO), type the trigger (for example `rn` for a shipped `rnorm` sample) and expand it (**Insert → Snippets**, or the shortcut bound under **Options → Shortcuts** — often **Ctrl+J**).
3. After an upgrade, **Merge** brings an old custom list forward instead of typing it again.

To add your own: copy a fragment, **New** on the snippets table, fill **Group**, **Function**, **Trigger**, paste the text, **Save**. Type the trigger and expand it. Tables live in the [data store](#data-store).

## Projects

See [Projects](projects.md). A Tinn-R project is **not** the Windows folder tree. **Windows expl.** and **Work expl.** walk the disk. A **project** gathers scattered files into **three levels** (project → group → file). The graphic tree **mirrors** the `.tps` text.

## Find and replace

Tick **Regular Expression** in the find dialog only when Search is a pattern, not a literal. IO and the script share that engine. Pocket card: [Regular expressions](regex.md) (`\1` in Search, `$1` in Replace).

A **file outline** (headings, functions) uses a different pattern table — same PCRE engine, different job: [Contents TOC](regex.md#contents-toc).

## A few Tools pages {#a-few-tools-pages}

`Ctrl+F8` opens Tools. The tree is grouped around work (R, projects, snippets), not around the old XML files.

- [R / Working dir](#working-dir) — see and set R's folder; keep favorites.
- [R explorer](#r-explorer) — objects in the session, with a short help hint.
- [R Card](#r-card) — function cheat-sheet; double-click inserts.
- [Snippets](#snippets) — see above; **Merge** after upgrades.
- [Comments](#comments-table) — comment/uncomment marks per language.
- [Contents TOC](regex.md#contents-toc) — outline of the current file (PCRE, not Find).
- [Results](#results) — Ini log, Search in files, Contents tree.
- [Differences](differences.md) — compare two files or folders.
- **AI** — generate, fix, or optimize scripts, then **Ins** into the editor or **R** to run. Optional; see [News 2026](news/2026.md).

When in doubt: **send one line**, read IO/LOG, repeat.

## Data store (SQLite) {#data-store}

Snippets, shortcuts, keystrokes, hotkeys, comments, contents (TOC), the R card, mirrors, and the file cache used to be XML packs. They now live in **SQLite** files (`data.db`, `cache.db`) inside Tinn-R's data folder (**Help → Ini files (path information)**). SQLite is a small on-disk database; you do not install a database server.

**Tools → Database** is the live view of those tables: **Shortcuts (app)**, **Keystrokes (editor)**, **Hotkeys (R)** (Send / Control / Custom), **Snippets**, **Contents (TOC)**, **Comments**. The R card and mirrors sit under **Tools → R**. Each table has Edit / Save / Cancel, **Restore default** (shipped pack for this version), and — where custom rows matter — **Merge**.

After an upgrade, open the table and **Merge** so rows you added come forward instead of rebuilding the list by hand. Restore default *replaces* the table with the factory pack; Merge *keeps* yours.

Filter boxes on the tables search as you type. That is the same data the S/K/H map, snippets popup, and R Card use.

## Shortcuts, keystrokes, and hotkeys {#skh}

**S/K/H** names three tables of key bindings: **S**hortcuts (Tinn-R menus), **K**eystrokes (editor commands), **H**otkeys (talking to R). One idea: bind keys without fighting Windows or R.

| Map | Scope | Where |
|-----|--------|--------|
| **Shortcuts (application)** | Tinn-R menus and actions. Work only while Tinn-R has focus. | **Options → Shortcuts / keystrokes / hotkeys (map)**, or Tools → Database → Shortcuts (app) |
| **Keystrokes (editor)** | Editor commands in the script, Term IO, and LOG. | Same map, Keystrokes tab; Tools → Database → Keystrokes (editor) |
| **Hotkeys (R)** | Send / Control / Custom instructions to R. Can run even when Tinn-R is not focused, if **Active**. | Same map, Hotkeys tab; Tools → Database → Hotkeys (R) |

A key already taken by Windows will not fire inside Tinn-R. The status bar can turn the **hotkey** set on and off quickly when another program needs those keys.

This page does not list every default binding. Bind **send line** (and anything you hit without looking) in the map; [Tips](tips.md) names the few visibility keys (`Ctrl+F8`, `Ctrl+F9`, `Ctrl+Alt+V`).

### Shortcuts (application) {#shortcuts}

The application shortcut table is the long list of commands. Some rows already have a default; others you fill. **Restore default** reloads the shipped map. **Save as default** / **Load** keep an extra map if you switch machines. **Merge** after an upgrade, as with snippets.

### Keystrokes (editor) {#keystrokes}

Keystrokes assign keys to editor commands shared by the script window, IO, and LOG. You change the key for an existing command; you do not invent new editor actions here. **Clear** drops the selected binding. **Restore default** and **Merge** work as on the other tables.

### Hotkeys (Send, Control, Custom) {#hotkeys}

Three sub-tables under Hotkeys (R):

#### Send {#hotkeys-send}

The usual **send** actions (line, selection, file, Smart Send, and the rest of the R toolbar). Bind the ones you use every day here if you want them as system hotkeys.

#### Control {#hotkeys-control}

**Control** instructions to the R session (clear, interrupt-style control, and the other R-control actions in that table). Same editor as Send: pick a row, set the key, save.

#### Custom {#hotkeys-custom}

**Custom** rows are instructions *you* write and send to R — a personal hotkey that runs, for example, `search()` or `View(...)` on the word under the caret. The number of rows is not capped. Placeholders still work:

| Pattern | What R receives |
|---------|-----------------|
| `search()` | `search()` as typed |
| `View(%s, title='View of iris dataset')` | `%s` becomes the word under the caret or the selection (`View(iris, …)` if the caret is on `iris`) |
| `source(%f, echo=TRUE, verbose=TRUE)` | `%f` becomes the active file path (forward slashes, quoted). Send-file rules still apply. |

**Restore default** and **Merge** exist on these tables too. A backup of your previous pack is kept under the `bkp` folder of the data path (**Help → Ini files**).

### S/K/H manager {#skh-manager}

**S/K/H manager** is the dialog that checks, replaces, and assigns keys across all three maps (application shortcuts, editor keystrokes, and R hotkeys). Open it with **Manager** on the S/K/H map. Use it when a new binding collides with one you already have.

## Highlighters {#highlighters}

A **highlighter** is the color scheme for a language (what counts as a keyword, a string, a comment). **Options → Highlighters (settings)** is the color grid for the script, Term IO, and LOG. Pick a highlighter from the list, then a token (identifier, keyword, string, comment, …). Set **foreground** one attribute at a time; you can set **background** for all attributes of that highlighter (or all highlighters) in one go. Active-line and bracket colors live on the same dialog.

**Options → Editor** (under Application options) is layout extras, not colors: minimap, folding, ruler, line state, wrap, gutter, edge column (default 80; `0` or negative hides it), tab width, font.

Some highlighters are **compound**: more than one language in one file. Samples in the color dialog include **R markdown** (` ```{ ` … ` ``` `), **R noweb** / **R doc** (`<<=` … `@`), **R html** (`<!--begin.rcode` … `end.rcode-->`), **HTML complex**, and **PHP complex**. Prefer changing the *simple* highlighters (R, TeX, HTML, …) if a color should stick.

**Options → Syntax (highlighter)** forces a highlighter when the file type is not what you are editing.

## Comments table {#comments-table}

Open this table when Comment / Uncomment uses the wrong marks, or when you add a language. **Tools → Database → Comments** (and **Tools → Comments**) lists comment marks per language: **line**, **begin**, **end**. Comment / uncomment on the Edit menu uses this table.

With **Auto detect language (recommended)** checked (**Options → Application → Main → General**), Tinn-R picks the language of the file, and — in a compound highlighter — the language of the line or selection. If you turn that off, the language you select is forced (the indicator arrow).

A selection that spans **two languages** is not commented; you get a warning. Select one language at a time.

**Restore default** reloads the shipped table. Edit, save, cancel work as on the other database dialogs.

## R Card {#r-card}

**Tools → R → Card** is a cheat-sheet table of common R functions (groups such as distributions, math, graphics, stats). It started from two published cards (Tom Short; Jonathan Baron) and is a table you can edit.

- Filter by **group** or **function**.
- A **double-click** inserts the selected row into the editor.
- **New** / **Delete** / **Edit** / **Save** maintain your rows. **Restore default** reloads the shipped card.

This is not R's `help()`. For the full page, use Help on a selected word in a running session. The card is for *insert and go*.

## Open URL {#open-url}

**File → Open URL** (also **Web** where that command is offered) downloads a file from an HTTP(S) address and opens it as text.

Tinn-R saves a copy in the system temporary folder and adds a `[hh_mm_ss]` suffix so the name is unique. Use **Save as** if you want a lasting path and a simpler name.

## File conversion {#file-conversion}

These converters turn markup (Markdown, wiki-like text, and similar) into HTML, LaTeX, and other formats. Tinn-R can drive three of them if they are installed and pointed at under **Options → Application → Processing → Conversion**:

| Tool | What it is | Help sample (**Help → File conversion (introduction)**) |
|------|------------|---------------------------------------------------------|
| **Deplate** | Wiki-like markup → LaTeX, HTML (page, site, slides), DocBook, plain | `deplate.dplt` |
| **Pandoc** | Universal converter (Markdown and many other formats). The file to convert must be **UTF-8**. | `pandoc.markdown` |
| **txt2tags** | One source → LaTeX, HTML, wiki targets, man page, … | `txt2tags.t2t` |

**Tools → Processing → Conversion** runs the conversion (Deplate to …, Pandoc dialog, txt2tags to …). **Help → File conversion** only **opens the intro samples** in the editor so you can read the markup and try a convert. Save samples in a path **without spaces** if a converter is picky.

Processing also covers **LaTeX** compile (DVI / PDF, with or without BibTeX) and viewers. Tinn-R is not a LaTeX IDE; it wires MiKTeX / TeX Live if you set the paths. A **main file** set on a [project](projects.md) wins over a main file set on the current buffer.

Upstream docs: [Deplate](http://deplate.sourceforge.net/), [Pandoc](https://pandoc.org/), [txt2tags](https://txt2tags.org/).

## Differences {#differences}

**Tools → Differences** compares two files or two folders. Dedicated page: [Differences](differences.md).

## R explorer {#r-explorer}

**Tools → R → Explorer** lists objects in the running R session (data frames, functions, and the rest of the workspace).

- **Refresh environment** asks R for loaded packages and shows a classified tree. Select a package (or `.GlobalEnv`, the workspace you type into) to list its objects.
- Filter by **object type** and by a **name fragment**.
- **Delete** removes a visible object from `.GlobalEnv` (select it first).
- **Double-click** inserts the name into the editor. **Drag** an object to the editor to open its textual description (function source, data).

Needs a running R started from Tinn-R.

## Working dir {#working-dir}

R’s **working directory** is the folder it uses unless you give a full path (`getwd()` / `setwd()`). **Tools → R → Working dir** shows that folder and lets you change it. Keep **favorites** in the combo (add / remove). Send the path to R when you want that folder to be `getwd()`.

This is R’s working directory, not the [project](projects.md) tree and not **Windows expl.** / **Work expl.**

## Results {#results}

**Tools → Results** collects output that is not the R conversation:

| Page | Role |
|------|------|
| **Ini log** | Paths, data-folder checks, and what loaded at startup. Copy this into a bug report — see [Feedback](basics.md#feedback). |
| **Search** | Hits from **Search in files**. Open a hit from the tree. |
| **Contents (TOC)** | Outline built from the current file — [Contents TOC](regex.md#contents-toc). |

**Tools → Viewer → Hex viewer** shows the active file as hex / text / Unicode-hex if you need to inspect bytes. It is a viewer, not the Results log.
