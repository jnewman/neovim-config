# Theme pairs

Core, non-plugin colorscheme config set in
[`lua/config/colorscheme.lua`](../lua/config/colorscheme.lua).

Five named **pairs**, each holding a day and a night colorscheme. The OS
light/dark setting picks the slot; `<leader>tt` picks the pair.

| Pair | Day | Night |
|------|-----|-------|
| `earthy` | [belafonte-day](plugins/belafonte-day.md) | [melange](plugins/melange.md) |
| `cyber` | [adventure-time](plugins/adventure-time.md) | [tokyonight](plugins/tokyonight.md) (Moon) |
| `emerald` | [django-smooth](plugins/django-smooth.md) | [django-reborn-again](plugins/django-reborn-again.md) |
| `black` | [chalk](plugins/chalk.md) | [gruvbox-dark-hard](plugins/gruvbox-dark-hard.md) |
| `blue` | [blue-dolphin](plugins/blue-dolphin.md) | [hivacruz](plugins/hivacruz.md) |

Each pair mirrors a Ghostty `theme = light:...,dark:...` line, so the editor
matches the surrounding terminal.

> **"Day" is the pair member, not the luminance.** Only `earthy` is a genuine
> light/dark pair. adventure-time (`#1f1d45`), both django themes, chalk (`#2b2d2e`),
> and blue-dolphin (`#006984`) are dark-background themes that happen to sit in
> day slots.

## Keybindings

| Key | Mode | Action |
|-----|------|--------|
| `<leader>tt` | Normal | Cycle to the next pair (`earthy` → `cyber` → `emerald` → `black` → `blue`) |

The active pair is written to `stdpath("state")/theme-pair.txt` and restored on
next launch. Delete that file to reset to `earthy`.

## Setting the pair and opacity from Nix

The package takes two arguments:

| Argument | Default | Effect |
|---|---|---|
| `themePair` | `null` | Pair used at every launch; wins over `theme-pair.txt` |
| `transparent` | `true` | Inherit the terminal's background/opacity; `false` paints the theme's opaque background |

`<leader>tt` still cycles pairs within a session. In a consuming nix-config
(home-manager, NixOS, etc.):

```nix
home.packages = [
  (inputs.neovim-config.packages.${pkgs.system}.default.override {
    themePair = "cyber"; # earthy | cyber | emerald | black | blue
    transparent = false;
  })
];
```

The wrapper sets these as `vim.g.theme_pair` / `vim.g.theme_transparent` before
`init` runs. If the pair id isn't recognized, you get a warning and the persisted
pair is used instead. A terminal app can't set its own opacity, so the opacity
level itself still comes from the terminal (e.g. Ghostty's `background-opacity`);
`transparent` only decides whether Neovim lets it show through.

## How the day/night switch works

Because nine of the ten themes are dark-background, the terminal's reported
background colour cannot tell the two slots apart. The **OS appearance setting**
is used instead:

| Platform | Source |
|---|---|
| Linux | XDG desktop portal — `org.freedesktop.appearance` / `color-scheme` |
| macOS | `defaults read -g AppleInterfaceStyle` |

The portal is used rather than `gsettings` because it is desktop-agnostic;
COSMIC ships no `gsettings` schemas. Portal values are `0` (no preference),
`1` (prefer dark), `2` (prefer light).

Check it by hand with:

```sh
gdbus call --session --dest org.freedesktop.portal.Desktop \
  --object-path /org/freedesktop/portal/desktop \
  --method org.freedesktop.portal.Settings.ReadOne \
  org.freedesktop.appearance color-scheme
```

Changes arrive by **subscription**, not polling: one `gdbus monitor` job starts
at `VimEnter` and is killed at `VimLeavePre`, so flipping the OS theme repaints
Neovim without any keypress. The signal is only a trigger — its payload is never
parsed, and the value always comes from a fresh query. On macOS, or on a host
without `gdbus`, the check runs on `FocusGained` instead.

## Config notes

- `lua/config/colorscheme.lua` **assigns** `'background'` from each theme's
  declared luminance before calling `:colorscheme`. melange and tokyonight both
  read `'background'`, and the terminal reports `dark` for every slot except
  `earthy` day, so it cannot be left to the terminal.
- Order matters: assigning `'background'` makes Neovim reload the active
  colorscheme, so it has to happen *before* the `:colorscheme` call.
- The eight themes with no upstream Neovim plugin live in `colors/` and generate
  their highlight groups with
  [mini.base16](https://github.com/nvim-mini/mini.base16). `task install`
  symlinks `colors/` into `~/.config/nvim`.
- `apply()` also overrides the `Cursor` highlight group to a high-contrast
  "glow" color on every switch, since no theme's own default is this vivid.
  It's picked from the pair member's `bg` field, not per colorscheme: amber
  (`#ffdb73`) on the nine dark-background themes, a deep burnt orange
  (`#7a2f00`) on belafonte-day's light background. Both clear a 4.5:1 contrast
  floor against every background they're used on.
- `apply()` then **clears the background** of the base editor groups
  (`Normal`, `NormalNC`, `SignColumn`, `FoldColumn`, `LineNr`, `CursorLineNr`,
  `EndOfBuffer`, `StatusLine`, `StatusLineNC`, `WinSeparator`). Neovim draws
  them in the terminal's default background, so Ghostty's
  `background-opacity` (or any terminal's transparency) shows through. A
  terminal can't report its opacity, so leaving these unpainted is the only way
  to inherit it. The theme's own background colour still comes from the
  matching Ghostty theme. Floats and popups keep their theme background so
  they stand out from the buffer behind them. Add a group name to
  `transparent_groups` to make it transparent too. Building with
  `transparent = false` skips this step.
- Before clearing, `apply()` saves the theme's real `Normal` background;
  `require("config.colorscheme").background()` returns it as `#rrggbb` for
  plugins that blend toward the background
  ([nvim-notify](plugins/notify.md)'s fades).
