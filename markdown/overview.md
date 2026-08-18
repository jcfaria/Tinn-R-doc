---
title: Overview
id: overview
---

# Overview

Tinn-R is a Windows editor for people who write **R**. It colors your scripts, sends code to R, and shows the answer next to the work.

Download it from [tinn-r.org](https://tinn-r.org/en/). From inside Tinn-R, **Help → Check for update** compares this build with the site — [Updater](updater.md).

## Five-minute start

1. Uninstall any older Tinn-R **before** installing a new one. Your preferences are kept.
2. Open Tinn-R. From version 3 onward there is nothing extra to configure before you work.
3. Set a **CRAN mirror** close to you — a nearby copy of the Comprehensive R Archive Network, used when Tinn-R installs or upgrades packages. `Ctrl+F8` → **Tools → R → Mirrors** → choose a mirror → apply (hourglass).
4. Connect R from the R toolbar. For everyday work, start **Rterm** and mark it *Default*. Tinn-R can also run **Rgui**, **Rscript**, and **Host** at the same time; the table below says when to use each.
5. Open **Help → Example of script (R)** and send a few lines. For a whole `if`, a function, or a ggplot, use **Smart Send** (it sends a complete statement, not only the current line).

If something looks wrong after an upgrade, do not reinstall in a loop. See [Tips](tips.md).

## Four R engines

An **engine** here is a running copy of R. Tinn-R can keep these four going **together**, independently, and send code to the one marked *Default*:

| Aspect | Rgui.exe | Rterm.exe | Rscript.exe | Host (`R.dll`) |
|--------|----------|-----------|-------------|----------------|
| Use it for | Long jobs, heavy compute | Everyday write and send | Batch: Sweave/knitr, formatters | Optional extra channel |
| Look | Separate R window (**SDI**: one document per window) | Term pane (IO and LOG) | Its own process and log | Same Term area; pick *Default* |
| Start it | From Tinn-R | From Tinn-R | From Tinn-R | From Tinn-R |

Always start R **from Tinn-R**. Details: [Basics](basics.md). What this rebuild added: [News 2026](news/2026.md).

## About {#about}

**Help → About** is the in-app card for this build: **Version**, **Project**, **Acknowledgments**, **Credits**, **Vision**, and **Licensing**.

- **Version** — number, copyright line, links to [tinn-r.org](https://tinn-r.org/en/), the SourceForge repository, and patch notes.
- **Licensing** — the application is **Mozilla Public License 2.0** (MPL-2.0) since 11 August 2026, after a new editor component (**TTextEditor**, MIT license) replaced the previous one. Credits still thank that older control as *Legacy*. Other libraries bundled with Tinn-R keep their own licenses.
- **Project / Credits / Acknowledgments / Vision** — authors, thanks, and the short project statement. The project is led by José Cláudio Faria. Tinn began as a Notepad replacement (*Tinn is not Notepad*); Tinn-R adds the R link.

Citation: **Help → Citation (put on clipboard)** copies a text citation. Contact: the address on [Basics → Feedback](basics.md#feedback).

The old printed book (Editus / Rmetrics) is an archive. It is not the current license text.

## What is new {#what-is-new}

Year pages: [News](news/index.md). The old Help file `Tinn-R_changes.t2t` told the same story; these News pages replace it. The public version register is [History](history.md).

## What this guide skips

It skips menu lists and full shortcut tables. News is a short “what changed for you,” not a developer diary.
