# diffbandit.nvim

## Purpose

A diff viewer built around a connector gutter. [`CoreyKaylor/diffbandit.nvim`](https://github.com/CoreyKaylor/diffbandit.nvim)
keeps both documents in their original shape and line numbers and draws the
relationship between them in a middle gutter, instead of padding either side.
The right pane is a real editable buffer (LSP, completion, undo, `:w`). Also
does Git review (changed files, commit logs, branch compares), hunk
staging, a commit panel, three-way merges, and folder diffs.

Lives alongside [diffview-nvim](diffview.md) (`<leader>gd`/`gh`/`gH`/`gc`); DiffBandit is under `<leader>gb`.

## Keybindings

| Key | Mode | Action |
|-----|------|--------|
| `<leader>gbb` | Normal | Open the repo's changed files, with the file panel |
| `<leader>gbs` | Normal | Staged changes only, with the file panel |
| `<leader>gbf` | Normal | Diff the current file (`:DiffBandit current`) |
| `<leader>gbc` | Normal | Toggle the commit panel (`:DiffBandit commit`) |
| `<leader>gbl` | Normal | Browse the commit log (`:DiffBandit log`) |
| `<leader>gbm` | Normal | Git workflow menu (`:DiffBandit menu`) |
| `<leader>gbq` | Normal | Close the DiffBandit view (`:DiffBandit close`) |

Plugin defaults inside a diff view (press `g?` in any DiffBandit window for the live list):

| Key | Action |
|-----|--------|
| `]c` / `[c` | Next / previous hunk |
| `]f` / `[f` | Next / previous changed file in a Git queue |
| `]s` | Snap the other pane to the cursor line |
| `<Space>` | Toggle stage for the active hunk |
| `>>` / `<<` | Apply left → right / right → left |
| `u` | Undo the last DiffBandit hunk action |
| `C` | Open or focus the commit panel |
| `q` | Close the diff session |

## Config Notes

- Not in nixpkgs — built from the `diffbandit-nvim-src` flake input (`nix flake update diffbandit-nvim-src` to bump)
- Uses default `diffbandit.setup()` — no custom options configured
- `<leader>gbb`/`<leader>gbs` call `require("diffbandit").git_panel()` instead of `:DiffBandit git`, so the review opens with the changed-files panel on the left (as the `diffbandit` launcher does). `:DiffBandit git` itself still opens only the diff; press `C` there for the panel. In the panel, `t` switches between the flat list and a folder tree, and `gzp` hides it
- Smooth bezier connectors render in terminals with Kitty graphics (Ghostty, Kitty) on Neovim 0.12+; elsewhere it falls back to Unicode glyphs
- Other subcommands (`:DiffBandit help` lists them all): `diff <left> <right>`, `buffers`, `folder`, `compare`, `merge`, `branches`, `stashes`
