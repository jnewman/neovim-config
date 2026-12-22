# helm-ls.nvim

## Purpose

Helm chart support, paired with the `helm_ls` language server
([helm-ls](https://github.com/mrjosh/helm-ls)). The plugin gives chart files
their own filetypes so the Helm server, not plain yamlls, handles them:

| Files | Filetype |
|-------|----------|
| `templates/*.yaml`, `*.yml`, `*.tpl`, `*.txt`; `helmfile*.yaml` | `helm` |
| `values*.yaml` | `yaml.helm-values` |

Without it, templates open as `yaml` and yamlls flags every `{{ ... }}` as an
error.

In those buffers, `helm_ls` provides:

- completion, hover and go-to-definition for `.Values.*`, read from the chart's
  `values.yaml`
- completion for built-in objects (`.Release`, `.Chart`, …) and Go template and
  Sprig functions
- `helm lint` diagnostics
- yaml-language-server checks (Kubernetes schema) on the YAML around the
  template code. helm_ls runs its own yaml-language-server for this.

The plugin adds editor features on top, using the tree-sitter `helm` parser:

- **Template conceal**: `{{ .Values.foo }}` is shown as its resolved value,
  except on the cursor line.
- **Indent hints**: virtual text that suggests the `nindent` for
  `include`/`toYaml` pipelines (current line only).
- **Action highlight**: the `if`/`else`/`end` (or `range`/`with`) keywords of
  the block under the cursor are highlighted.

## Keybindings

| Key | Mode | Action |
|-----|------|--------|
| `%` | Normal | Jump between matching `if`/`range`/`with` … `else` … `end` keywords (helm buffers; falls back to normal `%`) |

The LSP keys in [editor.md](../editor.md#language-servers) (`gd`, `K`,
`<leader>ca`, …) work in helm buffers. `gd` on `.Values.foo` jumps into
`values.yaml`.

## Config Notes

- Setup is in `lua/config/helm.lua`; the server is `helm_ls` in
  `lua/config/lsp.lua`, rooted at the nearest `Chart.yaml`. The `helm-ls`
  binary comes from `modules/lsp-tools.nix`.
- `commentstring` is `{{/* %s */}}` in helm buffers, so Comment.nvim writes
  template comments.
- Any `values*.yaml`, even outside a chart, gets `yaml.helm-values`. There
  helm_ls attaches instead of yamlls, so SchemaStore schemas don't apply to
  those files.
- The `helm` tree-sitter parser is bundled through `modules/plugins.nix`.
  `yaml.helm-values` is mapped to the `yaml` parser in
  `lua/config/treesitter.lua`.
