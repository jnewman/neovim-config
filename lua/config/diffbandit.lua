local map = vim.keymap.set

require("diffbandit").setup()

-- Open a Git review with the changed-files panel beside the diff, like the
-- standalone `diffbandit` launcher. `:DiffBandit git` alone opens only the
-- diff, and the panel would need a `C` press.
local function review(opts)
  return function()
    local ok, err = require("diffbandit").git_panel(opts)
    if not ok and err then
      vim.notify(tostring(err), vim.log.levels.ERROR, { title = "DiffBandit" })
    end
  end
end

map("n", "<leader>gbb", review({}), { desc = "Changed files (DiffBandit)" })
map("n", "<leader>gbs", review({ mode = "staged" }), { desc = "Staged changes (DiffBandit)" })
map("n", "<leader>gbf", "<cmd>DiffBandit current<cr>", { desc = "Current file diff (DiffBandit)" })
map("n", "<leader>gbc", "<cmd>DiffBandit commit<cr>", { desc = "Commit panel (DiffBandit)" })
map("n", "<leader>gbl", "<cmd>DiffBandit log<cr>", { desc = "Commit log (DiffBandit)" })
map("n", "<leader>gbm", "<cmd>DiffBandit menu<cr>", { desc = "Git menu (DiffBandit)" })
map("n", "<leader>gbq", "<cmd>DiffBandit close<cr>", { desc = "Close DiffBandit" })
