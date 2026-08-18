---
title: Projects
id: projects
---

# Projects

A Tinn-R **project** is not a folder tree dumped on the screen.

Windows already has that view. Tinn-R has **Windows expl.** and **Work expl.** for walking the disk. A **project** is something else: you **gather** scripts, data, notes, even PDFs that live in *different* places, and arrange them on a short tree made for one job.

## Three levels only

The tree is deliberately shallow:

1. **Project** — one `.tps` file, one task (an analysis, a package, a paper).
2. **Group** — a named set (scripts, data, paper, vignettes…). Like a folder in the *mind*, not necessarily a folder on disk.
3. **File** — a real path somewhere on the computer.

That is the whole depth. If you find yourself wanting a fourth level, make another group, or another project.

Double-click a file (or drag the project, a group, or a file onto the editor) to open it. Non-text files (PDF, PNG, …) can sit in the list so you remember they belong to the job; Tinn-R will not edit them.

## Not the same as the explorers

| Tools page | What it is |
|------------|------------|
| **Windows expl.** | The computer: favorites, filter by extension, menus like Explorer. Drag a file to the editor to open it. |
| **Work expl.** | The folder of the file you last opened. Fast local walk; drag to open. |
| **Project** | Your own three-level map of files that may be *scattered*. Save it. Open it tomorrow. Send a group to R. |

Use the explorers when you are hunting on disk. Use a project when the work is a **set**, not a directory.

Open Tools: `Ctrl+F8` → **Misc**.

## See one: Open demo

On the Project page, **Open demo** loads `pDemo.tps`. Click around. That is faster than a screenshot.

## Graphical mode and text mode (they mirror)

Two faces, **one** project.

**Graphical mode** is the tree with the yellow file-card icons: New, add group, add files, drag to regroup, rename from the popup. Enough for a small set.

**Text mode** is the `.tps` itself in the editor (**Edit as text file**). For a large set of groups and paths, typing is faster. Save (`Ctrl+S`), then **Reload from text file** — the tree is rebuilt from the text.

They are not two copies. Change one, rebuild the other. Graphic and text **mirror**.

## Start your own

1. New project (the small file-card) → stored as `.tps`. Put it next to the work, not as a souvenir on the desktop.
2. Add **groups** (green file-card).
3. Add **files** to a group, or straight under the project.
4. Drag to tidy. Expand or collapse groups with the toolbar.
5. **Save**. Closing Tools does not throw the project away.

A later session: the first file-card opens a project from the recent list.

## Send the set to R

If R scripts live in the project with a sensible group structure, the popup can send **one file**, **one group**, or the **whole project** to the interpreter. That is the point of gathering scattered files: one send for a package or a long analysis.

## Main LaTeX file (when the job is a book)

You can mark a project file as the **main** LaTeX source. Compile PDF/DVI/makeindex/BibTeX from any buffer in the project; Tinn-R still aims the compiler at that main file. The mark is for the session, not stored in the `.tps`. If both the project and the main window name a main file, the **project** wins.
