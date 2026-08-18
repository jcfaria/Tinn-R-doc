---
title: Overview
id: overview
---

# Overview

Tinn-R is a Windows editor for people who write **R**. It highlights your scripts, talks to R, and shows the answer next to the code.

Download it from [tinn-r.org](https://tinn-r.org/en/).

## Five-minute start

1. Uninstall any older Tinn-R **before** installing a new one. Your preferences are kept.
2. Open Tinn-R. From version 3 onward there is nothing extra to configure before you work.
3. Set a CRAN mirror close to you: `Ctrl+F8` → **Tools → R → Mirrors** → choose a mirror → apply (hourglass).
4. Connect R from the R toolbar. Tinn-R can run **four** R engines **at once**, independently: **Rterm.exe** (everyday), **Rgui.exe** (separate window, SDI), **Rscript.exe** (batch / knitr), and **R.dll** as **Host**. Mark one *Default*. Rterm is the usual choice.
5. Open **Help → Example of script (R)** and send a few lines. For a whole `if`, a function, or a ggplot, use **Smart Send**.

If something looks wrong after an upgrade, do not reinstall in a loop. See [Tips](tips.md).

## Four R engines

Tinn-R can keep these running **together**, independently:

| Aspect | Rgui.exe | Rterm.exe | Rscript.exe | Host (`R.dll`) |
|--------|----------|-----------|-------------|----------------|
| Use it for | Long jobs, heavy compute | Everyday write and send | Batch: Sweave/knitr, formatters | Optional extra channel |
| Look | Separate R window (**SDI**) | Term pane (IO and LOG) | Its own process and log | Same Term area; pick *Default* |
| Start it | From Tinn-R | From Tinn-R | From Tinn-R | From Tinn-R |

Always start R **from Tinn-R**. Details: [Basics](basics.md). What this rebuild added: [News 2026](news/2026.md).

## About {#about}

**Help → About** is the in-app card for this build: **Version**, **Project**, **Acknowledgments**, **Credits**, **Vision**, and **Licensing**.

- **Version** — number, copyright line, links to [tinn-r.org](https://tinn-r.org/en/), the SourceForge repository, and patch notes.
- **Licensing** — the application is **Mozilla Public License 2.0** (MPL-2.0) since 11 August 2026, after **TTextEditor** (MIT) replaced the old edit control. Credits still thank that control as *Legacy*. Third-party trees keep their own licenses.
- **Project / Credits / Acknowledgments / Vision** — authors, thanks, and the short project statement. The project is led by José Cláudio Faria. Tinn began as a Notepad replacement (*Tinn is not Notepad*); Tinn-R adds the R link.

Citation: **Help → Citation (put on clipboard)** copies a text citation. Contact: the address on [Basics → Feedback](basics.md#feedback).

The old printed book (Editus / Rmetrics) is an archive. It is not the current license text.

## What is new {#what-is-new}

Year pages: [News](news/index.md). The old Help file `Tinn-R_changes.t2t` is the same story, superseded by those pages. The public version register is [History](history.md).

## What this guide skips

It skips menu lists and full shortcut tables. News is a short “what changed for you,” not a developer diary.
