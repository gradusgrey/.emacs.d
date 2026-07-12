# CLAUDE.md — Emacs Configuration Guide

## Overview

This is a personal Emacs configuration using a **literate programming** approach. The canonical source of truth is `config.org`: a single Org-mode file containing all configuration as code blocks. `init.el` is minimal, setting up package archives and calling `org-babel-load-file` to tangle and load `config.org`. Both files have `buffer-read-only: t` in their headers.

**All meaningful configuration edits belong in `config.org`, not `init.el`.**

## File Structure

| File/Dir | Purpose |
|----------|---------|
| `config.org` | Literate config: all packages, settings, keybindings |
| `init.el` | Bootstrap only: package archives + `org-babel-load-file` |
| `snippets/LaTeX-mode/` | YASnippet templates for AUCTeX |
| `snippets/org-mode/` | YASnippet templates for Org-mode |
| `audio/` | Sound files used by org-pomodoro |

## Architecture of `config.org`

The file is organized into top-level headings:

- **General**: UI (themes, fonts, modeline), hooks, ghostel (terminal), writeroom
- **Editing**: flyspell, company, yasnippet, which-key, multiple-cursors
- **PDF**: pdf-tools
- **org**: org, org-modern, org-roam, org-journal, org-pomodoro, calfw, zotxt, org-remark
- **LaTeX**: AUCTeX (LuaTeX engine, Skim viewer), cdlatex with custom symbol/modify/command alists
- **Programming Languages**: Python (stub), JSON
- **Lean**: lean4-mode
- **RSS**: elfeed, elfeed-org, elfeed-notifier
- **LLM integration**: gptel (Claude Haiku 4.5 backend), copilot, claude-code-ide
- **GitHub integration**: Magit, git-gutter

## Key Conventions

- **Package management**: `use-package` with `:ensure t` as default. VC packages use `:vc (:url ...)` syntax (Emacs 29+ built-in).
- **Theme**: `doom-nord-light` (light, default) and `doom-material` (dark). Custom faces applied via `my/customize-theme-faces`.
- **LaTeX engine**: LuaTeX (`TeX-engine 'luatex`). PDF viewer is Skim via SyncTeX.
- **cdlatex symbols**: `@` triggers math symbols, `` ` `` triggers modifiers. Full mappings in `cdlatex-math-symbol-alist` and `cdlatex-math-modify-alist`.
- **org-roam**: Database at `~/Org/OrgRoam/`, keybindings under `C-c n`.
- **Org capture templates**: `t` = TODO, `j` = journal, `r` = weekly review, `k` = quote, `b` = book.
- **Completion stack**: vertico (indexed, reverse, directory modes) + orderless + marginalia + nerd-icons-completion + company (overlay tooltip for fullscreen compatibility).
- **YASnippet**: Uses `yas-global-mode` with explicit `yas-snippet-dirs`, not mode-specific hooks. Snippet directories must be lowercase (`latex-mode`, `org-mode`) regardless of major mode name. Global mode ensures templates load at startup.
- **Ghostel** (terminal emulator, `* Shell` heading): explicit face control independent of theme. `ghostel-default` sets font (MonaspiceAr Nerd Font) and Nord dark colors (`#D8DEE9`/`#2E3440`) so the terminal stays dark under the light `doom-nord-light` theme. Each `ghostel-color-*` face is set individually to the Nord dark palette. Bound to `` C-` `` with shell `/usr/local/bin/fish`.

## Applying Changes

After editing `config.org`, reload with:
```
M-x org-babel-load-file RET ~/.emacs.d/config.org RET
```
Or restart Emacs. `org-babel-load-file` tangles and loads on the fly with no separate build step.

## Org-mode LaTeX Preview

### Centering display math overlays

To center display math (`\[...\]` and `\begin{...}...\end{...}`) LaTeX preview overlays in Org, use `:after` advice on `org-place-formula-image`. Note: `org-latex-preview-update-overlay-functions` exists in Org 9.7.11+ but is never run. When advising, use `overlays-in` with the `beg` and `end` arguments (nth 2 and nth 3 from `org-place-formula-image`'s parameters), not `overlays-at` (point). Point is at the overlay's end after placement, so `overlays-at` would miss it.
