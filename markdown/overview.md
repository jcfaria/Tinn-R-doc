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

## What this guide skips

It skips menu lists and full shortcut tables. News is a short “what changed for you,” not a developer diary.
