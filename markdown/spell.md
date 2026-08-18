---
title: Spell
id: spell
---

# Spell

Tinn-R checks spelling with **Hunspell** (the same engine LibreOffice uses). There is **no extra installer**. You drop a pair of files into a `spell` folder; the language combo on the **Spell** bar lists them.

The wavy underline is for the **focused editor** (the script, or Term). The **Spell** button turns it on.

## Where to put dictionaries

Tinn-R looks in this order:

| Place | Path |
|-------|------|
| Next to the program | `<Tinn-R folder>\spell\` |
| Portable copy | `spell\` next to `Tinn_R_portable.exe` |
| Your data folder | `%APPDATA%\Tinn-R\spell\` (installed) or `<data folder>\spell\` (portable) |

**Help → Ini files (path information)** shows the data folder. Extra languages you add there survive a program upgrade. Packs that ship with Tinn-R live beside the executable.

The 64-bit `Hunspell.dll` must sit in `spell\` **or** in the same folder as the `.exe`. Without it, the combo is empty even if the `.dic` files are there.

## How to add a language

1. Get a Hunspell / LibreOffice pack. Keep the language code (`de_AT`, `pt_BR`, …).
2. Copy **both** files, same stem:

   - `xx_YY.aff`
   - `xx_YY.dic`

   A `.dic` without its `.aff` is ignored.
3. Restart Tinn-R (or reopen the session). The Spell combo lists every matching pair.
4. Pick the language. Turn **Spell** on for the wavy underlines in the editor that has focus.

## What ships

Fourteen packs come with a current build: `en_US`, `en_GB`, `pt_BR`, `pt_PT`, `es_ES`, `fr_FR`, `de_DE`, `it_IT`, `nl_NL`, `pl_PL`, `ru_RU`, `ca_ES`, `sv_SE`, `uk_UA`. A usual extra source is the [LibreOffice dictionaries](https://github.com/LibreOffice/dictionaries).

## Do not confuse these

- **Add to dictionary** writes `user_words.txt` in that same `spell` folder. It is *your* word list, not a new `.dic`.
- The old **Tools → Spell** panel that talked to Microsoft Office is gone. Only this Hunspell path counts.
