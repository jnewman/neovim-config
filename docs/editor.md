# Editor keymaps

Core, non-plugin keymaps set in [`lua/config/keymaps.lua`](../lua/config/keymaps.lua).
Plugin-specific bindings live on each plugin's page under [plugins/](README.md).

The leader key is `<Space>`.

## General

| Key | Mode | Action |
|-----|------|--------|
| `<Esc>` | Normal | Clear search highlight (`nohlsearch`) |
| `<leader>cf` | Normal | Format the current buffer (via conform) |

## Window navigation

Vim's `<C-w>` defaults still work; these are convenience shortcuts.

| Key | Mode | Action |
|-----|------|--------|
| `<C-h>` | Normal | Move to the left window |
| `<C-j>` | Normal | Move to the lower window |
| `<C-k>` | Normal | Move to the upper window |
| `<C-l>` | Normal | Move to the right window |

## Editing

| Key | Mode | Action |
|-----|------|--------|
| `<` | Visual | Indent left and keep the selection |
| `>` | Visual | Indent right and keep the selection |
| `J` | Visual | Move the selection down one line |
| `K` | Visual | Move the selection up one line |
| `n` | Normal | Next search result, centred |
| `N` | Normal | Previous search result, centred |

## Bottom terminal

A shell in a horizontal split at the bottom (~30% of editor height). The buffer
is kept alive when hidden, so toggling off and back on resumes the same session.
Moving focus back into the terminal window automatically re-enters terminal-insert
mode, so the cursor returns to the prompt without hiding and re-showing the split.

| Key | Mode | Action |
|-----|------|--------|
| `<C-/>` | Normal / Terminal | Toggle the bottom terminal |
| `<Esc><Esc>` | Terminal | Leave terminal-insert mode (`<C-\><C-n>`) |

## Language servers

Set in `lua/config/lsp.lua`. These keys apply in any buffer with a language
server attached.

| Key | Mode | Action |
|-----|------|--------|
| `gd` | Normal | Go to definition |
| `gD` | Normal | Go to declaration |
| `gr` | Normal | Go to references |
| `K` | Normal | Hover docs |
| `<leader>rn` | Normal | Rename symbol |
| `<leader>ca` | Normal | Code action |
| `[d` / `]d` | Normal | Previous / next diagnostic |

rust-analyzer is rooted at the Cargo workspace (from `cargo metadata`), so one
server covers every member crate. Files that `gd` opens in dependency or
toolchain sources (`~/.cargo/registry`, `~/.rustup`, `/nix/store`) reuse that
server. It needs the project's `cargo` on `PATH` (e.g. from its dev shell) to
load dependencies; without it, `gd` into crates returns no location.

## Project-local config

`exrc` is on: Neovim runs a `.nvim.lua` in the directory it starts in and in
each parent directory, once you have trusted that file. Neovim prompts the
first time it finds an untrusted file, and again whenever the file changes.
Trust is per file (`:trust`, `:trust ++deny`, `:trust ++remove`); there is no
directory-wide trust.

Use it for per-project language-server settings, e.g. enabling a Cargo feature
so rust-analyzer analyzes code behind it:

```lua
vim.lsp.config("rust_analyzer", {
  settings = { ["rust-analyzer"] = { cargo = { features = { "oxigraph/spanner" } } } },
})
```
