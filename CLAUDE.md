# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a personal Emacs configuration using a **literate programming** approach. The canonical source of truth is `config.org` — a single Org-mode file that contains all configuration as code blocks. `init.el` is minimal: it sets up package archives and calls `org-babel-load-file` to tangle and load `config.org`. Both `init.el` and `config.org` have `buffer-read-only: t` set in their file headers.

**All meaningful configuration edits belong in `config.org`, not `init.el`.**

## File Structure

| File/Dir | Purpose |
|----------|---------|
| `config.org` | Literate config — all packages, settings, keybindings |
| `init.el` | Bootstrap only: package archives + `org-babel-load-file` |
| `snippets/LaTeX-mode/` | YASnippet templates for AUCTeX |
| `snippets/org-mode/` | YASnippet templates for Org-mode |
| `audio/` | Sound files used by org-pomodoro |

## Architecture of `config.org`

The file is organized into top-level headings:

- **General** — UI (themes, fonts, modeline), hooks, vterm, writeroom
- **Editing** — flyspell, company, yasnippet, which-key, multiple-cursors
- **PDF** — pdf-tools
- **org** — org, org-modern, org-roam, org-journal, org-pomodoro, calfw, zotxt, org-remark
- **LaTeX** — AUCTeX (LuaTeX engine, Skim viewer), cdlatex with custom symbol/modify/command alists
- **Programming Languages** — Python (stub), JSON
- **Lean** — lean4-mode
- **RSS** — elfeed + elfeed-org + elfeed-notifier
- **LLM integration** — gptel (Claude Haiku 4.5 backend with `claude-haiku-4-5-20251001` model), copilot, claude-code-ide
- **GitHub integration** — Magit, git-gutter

## Key Conventions

- **Package management**: `use-package` with `:ensure t` as default; VC packages use `:vc (:url ...)` syntax (Emacs 29+ built-in).
- **Theme**: `doom-nord-light` (light, default) and `doom-material` (dark). Custom faces are applied via `my/customize-theme-faces`.
- **LaTeX engine**: LuaTeX (`TeX-engine 'luatex`); PDF viewer is Skim via SyncTeX.
- **cdlatex symbols**: `@` triggers math symbols, `` ` `` triggers math modifiers. See the `cdlatex-math-symbol-alist` and `cdlatex-math-modify-alist` sections for the full mappings.
- **org-roam**: Database at `~/Org/OrgRoam/`, keybindings under `C-c n`.
- **Org capture templates**: `t` = TODO, `j` = journal, `r` = weekly review, `k` = quote, `b` = book.
- **Completion stack**: vertico (with `vertico-indexed-mode`, `vertico-reverse-mode`, `vertico-directory`) + orderless + marginalia + nerd-icons-completion + company (overlay-based tooltip for fullscreen compatibility).
- **YASnippet**: Uses `yas-global-mode` with explicit `yas-snippet-dirs` (not mode-specific hooks). Snippet directories must be lowercase (`latex-mode`, `org-mode`) despite the major mode names. Global mode ensures snippets are loaded on startup; individual hooks alone don't load templates into memory.
- **Ghostel** (terminal emulator, `* Shell` heading): explicit face control instead of relying on theme inheritance. `ghostel-default` sets font (MonaspiceAr Nerd Font) and Nord dark fg/bg (`#D8DEE9`/`#2E3440`) so the terminal stays dark even under the light `doom-nord-light` theme. Each `ghostel-color-{black,red,green,yellow,blue,magenta,cyan,white}` face is set individually via `set-face-attribute` to the Nord dark palette — no `:ensure t` needed since ghostel is already installed. Bound to `` C-` ``; shell is `/usr/local/bin/fish`.

## Applying Changes

After editing `config.org`, reload with:
```
M-x org-babel-load-file RET ~/.emacs.d/config.org RET
```
Or restart Emacs. There is no build/compile step — `org-babel-load-file` tangles and loads on the fly.

## Org-mode LaTeX Preview

### Centering display math overlays

To center display math (`\[...\]` and `\begin{...}...\end{...}`) LaTeX preview overlays in Org, use `:after` advice on `org-place-formula-image`. Note: `org-latex-preview-update-overlay-functions` exists in Org 9.7.11+ but is never run. When advising, use `overlays-in` with the `beg` and `end` arguments (nth 2 and nth 3 from `org-place-formula-image`'s parameters), not `overlays-at` (point), since point is at the overlay's end after placement.
