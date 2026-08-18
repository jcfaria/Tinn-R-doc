---
title: Regular expressions
id: regex
---

# Regular expressions

Find and Replace in Tinn-R can hunt for a **pattern**, not only a fixed word. Tick **Regular Expression** in the find dialog. Leave it off when you mean the characters as written. Open this page for that Find / Replace work, or for a clickable file outline (TOC) at the end.

Spell check is **not** this engine. Wavy underlines on misspelled words come from [Hunspell](spell.md). Regex here is Find, Replace, and Search in files.

## PCRE, not the old SynEdit regex

The pattern language here is **PCRE** — Perl-*compatible* regular expressions, the flavor many editors and testers use. You do not need to know Perl; the pocket card below is enough for everyday Find / Replace. Tinn-R’s current editor uses that library; the previous editor used a different one (SynEdit / TRegExpr).

Lookaheads and lookbehinds (match only if text ahead or behind fits, without consuming it) and other Perl-style constructs that used to fail or diverge now behave as they do in PCRE. That is **not** a promise of a perfect match with the latest `perl.exe` — PCRE documents a short list of differences. When you test a pattern outside Tinn-R, set the flavor to **PCRE** ([regex101](https://regex101.com)).

The pocket card below still holds for everyday use. In **Replace**, numbered groups are `$1` … `$9` (`$0` is the whole match). In **Search**, repeating a group is `\1` … `\9`.

This page is adapted from the same tutorial the old User Guide used ([PSPad](http://www.pspad.com/) help), cut down to what you type next to an R script. For a full course, use [regular-expressions.info](https://www.regular-expressions.info/).

## Simple matches

Most characters match themselves. `bluh` finds `bluh`.

Metacharacters (`^ . * + ? ( ) [ ] { } | \ $`) need a backslash if you want the symbol: `\^` is a caret, `\\` is a backslash.

| Pattern | Finds |
|---------|--------|
| `foobar` | `foobar` |
| `\^FooBarPtr` | the text `^FooBarPtr` |

Escapes for special characters: `\t` tab, `\n` newline, `\r` carriage return, `\x20` a space.

## The few signs that do the work

| Pattern | Meaning |
|---------|---------|
| `.` | Any one character on the line |
| `^` / `$` | Start / end of line (`^foobar$` is a line that is only that word) |
| `\d` `\w` `\s` | Digit; word character (`[A-Za-z0-9_]`); whitespace |
| `\D` `\W` `\S` | The opposites |
| `\b` | Word edge (`\bmean\b` is the function name, not `meaningful`) |
| `[aeiou]` | One of these |
| `[^aeiou]` | One *not* in the list |
| `[a-z]` | A range. Put `-` first or last if you mean a minus. |
| `*` `+` `?` | Zero or more; one or more; zero or one — all **greedy** (take as much as they can) |
| `*?` `+?` `??` | Same counts, **non-greedy** (as little as they can) |
| `{2}` `{2,}` `{2,3}` | Exactly two; two or more; two or three |

A vertical bar is **or**. Write it inside parentheses so the rest of the pattern does not split: `foo(bar|foo)` finds `foobar` or `foofoo`. Inside `[…]` a bar is just a character.

`foob.r` matches `foobar`, `foobbr`, `foob1r`. `foob\dr` wants a digit: `foob1r`, not `foobar`.

Greedy vs shy, on `abbbbc`: `b+` eats `bbbb`; `b+?` eats one `b`.

## Groups, Find, and Replace

Parentheses `(…)` remember a piece. In the **Search** box, `\1` … `\9` mean “that piece again.” In the **Replace** box, the same memories are `$1` … `$9` (`$0` is the whole match).

Find a doubled word: `(.)\1+` catches `aaaa` and `cc`; `(.+)\1+` catches `abab` and `123123`. A lookahead such as `mean(?=\()` finds `mean` only when `(` follows — that kind of pattern is PCRE, not old SynEdit regex.

**A date you can use.** European `26.8.1994` or `26/8/1994` → ISO `1994-8-26`:

- Search: `([0-9]{1,2}).([0-9]{1,2}).([0-9]{4})`
- Replace: `$3-$2-$1`
- Regular Expression **on**

The dots in Search are “any character,” so they also accept `/`. That is the whole procedure: pattern in Search, memories in Replace, box checked.

## In Tinn-R

The same engine serves the editor and Term when you search there. Turn the option on only for that search; a forgotten tick is why a search for `mean(` can suddenly fail to find `mean(` when `(` is special.

Send-line does not use this. Open this page when you rename a column through 400 lines, or when you clean a messy export before it meets R.

## Contents TOC (PCRE) {#contents-toc}

**Contents (TOC)** builds a clickable outline of the **current file** (functions, headings, or whatever the pattern captures). It is not Find / Replace. The outline comes from a table of **file extension → PCRE pattern**.

The table lives in the [data store](working.md#data-store): **Tools → Database → Contents (TOC)**. Each row has **extension**, **description**, **regex** (PCRE, case insensitive when you pick it from the combo), and an optional **URL**. **Merge** after an upgrade if you added patterns; **Restore default** reloads the shipped table.

To build the tree: open a file, then **Make TOC** (File toolbar / Tools → Results → Contents). Tools opens on **Results → Contents (TOC)**. The combo there is “select a pattern (PCRE — case insensitive).” Expand / collapse the tree; click a hit to jump. Copy a regex from the table popup if you want it on the clipboard.

If the file has no extension (an unsaved template), Tinn-R uses the **syntax** combo to pick a pattern. If no pattern matches that type, you get a warning — add a row for that extension rather than forcing Find.

The same PCRE library as Find; a different table and a different job. Pocket card above is still Find / Replace (`\1` vs `$1`).
