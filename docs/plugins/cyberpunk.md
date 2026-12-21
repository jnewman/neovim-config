# cyberpunk

## Purpose

The day half of the **`cyber`** pair; [adventure-time](adventure-time.md) is the
night half. A port of Ghostty's "Cyberpunk" terminal theme: a deep purple
background with neon green, cyan, pink, and yellow accents.

Cyberpunk has no maintained Neovim colorscheme, so it lives in this repo at
`colors/cyberpunk.lua` and generates its highlight groups with
[mini.base16](https://github.com/nvim-mini/mini.base16), which covers
treesitter, LSP, gitsigns, indent-blankline, telescope, which-key, blink.cmp,
and markview.

## Keybindings

See [theme pairs](../themes.md). `<leader>tt` cycles pairs, not individual
themes.

## Config Notes

- Despite the day slot this is a **dark-background** theme (`#332a57`)
- Background and foreground come verbatim from Ghostty
- Every accent is an unmodified Ghostty ANSI color. The neon palette already
  clears 4.5:1 against the background (the lowest, red `#ff7092`, is 4.96:1)
- One value needed lifting:

  | Slot | Role | Source | Final | Ratio |
  |------|------|--------|-------|-------|
  | `base03` | comments, line numbers | `#595959` | `#999999` | 1.86 → 4.58 |

- Ghostty's selection (`#c1deff` with black text) is too light for `base02`,
  which mini.base16 also uses for the statusline, separators, and LSP
  references. `base02` is a darker purple (`#4b4080`), and an explicit `Visual`
  override restores Ghostty's selection colors after `setup()`
