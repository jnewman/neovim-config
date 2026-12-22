-- Helm chart editing.
--
-- helm-ls.nvim's ftdetect sets the `helm` filetype on `templates/*.{yaml,yml,
-- tpl,txt}` and `helmfile*.yaml`, and `yaml.helm-values` on `values*.yaml`;
-- the helm_ls language server (lua/config/lsp.lua) attaches to both. The plugin
-- also sets the gotmpl commentstring and makes `%` jump between matching
-- `if`/`range`/`with` ... `end` keywords in helm buffers.
--
-- The features below run on the tree-sitter `helm` parser, bundled by Nix.
require("helm-ls").setup({
  -- Show the resolved value of `{{ .Values.foo }}` in place of the template,
  -- except on the cursor line. Uses the attached helm_ls server.
  conceal_templates = { enabled = true },
  -- Virtual-text indent hints for `include`/`toYaml` pipelines, on the
  -- current line only to keep the buffer quiet.
  indent_hints = { enabled = true, only_for_current_line = true },
  -- Highlight the `if`/`else`/`end` (etc.) of the block under the cursor.
  action_highlight = { enabled = true },
})
