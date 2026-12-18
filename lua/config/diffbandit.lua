local map = vim.keymap.set

require("diffbandit").setup()

map("n", "<leader>gbb", "<cmd>DiffBandit git<cr>", { desc = "Changed files (DiffBandit)" })
map(
  "n",
  "<leader>gbs",
  "<cmd>DiffBandit git --staged<cr>",
  { desc = "Staged changes (DiffBandit)" }
)
map("n", "<leader>gbf", "<cmd>DiffBandit current<cr>", { desc = "Current file diff (DiffBandit)" })
map("n", "<leader>gbc", "<cmd>DiffBandit commit<cr>", { desc = "Commit panel (DiffBandit)" })
map("n", "<leader>gbl", "<cmd>DiffBandit log<cr>", { desc = "Commit log (DiffBandit)" })
map("n", "<leader>gbm", "<cmd>DiffBandit menu<cr>", { desc = "Git menu (DiffBandit)" })
map("n", "<leader>gbq", "<cmd>DiffBandit close<cr>", { desc = "Close DiffBandit" })
