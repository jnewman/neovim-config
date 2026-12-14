# adventure-time

## Purpose

The day half of the **`cyber`** pair; [tokyonight](tokyonight.md) Moon is the
night half. A port of Ghostty's "Adventure Time" terminal theme — a deep navy
background with a warm peach foreground and saturated orange, gold, green, and
blue accents.

Adventure Time has no maintained Neovim colorscheme, so it lives in this repo at
`colors/adventure-time.lua` and generates its highlight groups with
[mini.base16](https://github.com/nvim-mini/mini.base16) — which covers
treesitter, LSP, gitsigns, indent-blankline, telescope, which-key, blink.cmp,
and markview.

## Keybindings

See [theme pairs](../themes.md) — `<leader>tt` cycles pairs, not individual
themes.

## Config Notes

- Despite the day slot this is a **dark-background** theme (`#1f1d45`)
- Background, foreground, and visual selection come verbatim from Ghostty
- Accents are Ghostty's ANSI colors; red uses the bright variant (`#fc5f5a`)
  because normal red (`#bd0013`) is only 2.40:1 against the background
- Contrast floors: **4.5:1** for the high-traffic roles (comments, line numbers,
  strings, functions, delimiters) and **3:1** for the accents
- Three values needed lifting, each kept on its Ghostty hue:

  | Slot | Role | Source | Final | Ratio |
  |------|------|--------|-------|-------|
  | `base03` | comments, line numbers | `#4e7cbf` | `#618ac6` | 3.76 → 4.51 |
  | `base0E` | keywords | `#665993` | `#7163a1` | 2.59 → 3.03 |
  | `base0F` | delimiters | `#9b5953` | `#b57a74` | 2.99 → 4.55 |
