---
title: Updater
id: updater
---

# Updater

This dialog checks whether a newer Tinn-R — or only a **Smart Send** pack — is on the project site. **Help → Check for update** opens it. You then choose what to fetch: the application, the pack, or both.

You need an internet connection. If Tinn-R cannot reach the network, it warns on the status bar and the dialog does not open.

The left strip is the Tinn-R logo (artwork only). The options that matter sit to the right of it.

Settings are kept when you install a new version. Still uninstall the previous copy with **its own** uninstaller before you run a new setup — [Basics](basics.md).

## Versions (info) {#versions}

Read-only numbers, filled when the dialog opens: this build, plus the latest advertised file from `https://tinn-r.org/update/new_version.txt`.

### Current {#current}

The version of the Tinn-R you are running (the executable’s file version).

### Available {#available}

The version advertised on the update site (taken from the setup or portable file name listed in that text). Green when a newer build is listed.

### Released {#released}

The date and time of that advertised file (as published on the update site). Green with **Available**.

If **Available** is newer than **Current**, the heading says a new version is available. If not, it says the application is up to date — you can still fetch the Smart Send pack.

## Update {#update}

Radio group. Choose what **Download** will fetch: the Tinn-R program, only the Smart Send pattern pack, or both.

### Application {#application}

The Tinn-R program itself: a `_setup.exe` if this is an installed copy, or a `_portable.zip` if the window title says *portable*. This is the full update.

### Smart pack {#smart-pack}

The **Smart Send** rule pack only (`Tinn-R_smart.trsmart`). That is the pattern list Smart Send uses to recognize a whole statement (`if`, ggplot, function); it is not a new `.exe`. After the file arrives, Tinn-R installs it into the data folder. If the pack is missing on the server or the import fails, a warning explains why. See [News 2026](news/2026.md#smart-send).

### Both {#both}

The Smart Send pack first, then the application, in one **Download**.

## What is new? {#what-is-new}

A link, shown only when a newer **application** is listed. It opens the patch notes on the project site (`https://tinn-r.org/en/download#patch`) so you can read what changed before you download. It is not this User Guide’s [News](news/index.md) index (that index is the same story, written for lookup).

## Download {#download}

Starts the transfer. The button disables while work runs.

| Your copy | What happens |
|-----------|----------------|
| Installed | The setup is saved in Tinn-R’s temporary folder. When it finishes, **Download** hides and **Install** appears (**Cancel** hides). |
| Portable | You pick a folder. The zip is saved there. A message gives the path; unzip it yourself where you want the new copy. **Download** hides; **Cancel** becomes **Close**. There is no **Install** — Tinn-R does not replace a portable tree for you. |

**Smart pack** alone does not hide **Download**: you can fetch the pack again if you need to.

Files come from `https://tinn-r.org/update/` (the pack from the `smart/` folder on that same host). While the transfer runs, **What is new?** is hidden.

## Progress {#progress}

Shown only during (and after) a download:

| Control | Meaning |
|---------|---------|
| Status line | What is happening (`Downloading Smart pack …`, `Download finished …`, and similar). |
| Progress bar | Bytes received. |
| Size | How large the finished application file is. |

Not used for a Smart-pack-only fetch beyond the status line.

## Install {#install}

Installed copies only, and only after a successful application download. Tinn-R closes (it keeps the setup file in the temporary folder instead of deleting it) and runs that `_setup.exe`. Follow the installer. Uninstall the previous version first — [Basics](basics.md).

Portable copies never show this button.

## Cancel {#cancel}

Closes the dialog without installing. **Escape** does the same. After a portable download, the caption is **Close** (the zip is already on disk). After an installed download, this button hides so **Install** can take its place.

## Help {#help}

Lamp button, left of the footer (same pattern as Options and About). This page is the Help topic for the dialog. The application button does not yet open the web URL.
