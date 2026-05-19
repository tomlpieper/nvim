-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

local non_c_line_comments_by_filetype = {
  lua = "--",
  python = "#",
  sql = "--",
}
local lspconfig = require("lspconfig")

-- Activate Lua
lspconfig.lua_ls.setup({})

-- Activate Bash
lspconfig.bashls.setup({})
local function comment_out(opts)
  local line_comment = non_c_line_comments_by_filetype[vim.bo.filetype] or "//"
  local start = math.min(opts.line1, opts.line2)
  local finish = math.max(opts.line1, opts.line2)

  vim.api.nvim_command(start .. "," .. finish .. "s:^:" .. line_comment .. ":")
  vim.api.nvim_command("noh")
end
vim.env.PATH = vim.env.HOME .. "/home/tom/.venvs/ml/bin/jupytext" .. vim.env.PATH
local function uncomment(opts)
  local line_comment = non_c_line_comments_by_filetype[vim.bo.filetype] or "//"
  local start = math.min(opts.line1, opts.line2)
  local finish = math.max(opts.line1, opts.line2)

  pcall(vim.api.nvim_command, start .. "," .. finish .. "s:^\\(\\s\\{-\\}\\)" .. line_comment .. ":\\1:")
  vim.api.nvim_command("noh")
end

vim.api.nvim_create_user_command("CommentOut", comment_out, { range = true })
vim.keymap.set("v", "<leader>co", ":CommentOut<CR>")
vim.keymap.set("n", "<leader>co", ":CommentOut<CR>")

vim.api.nvim_create_user_command("Uncomment", uncomment, { range = true })
vim.keymap.set("v", "<leader>nc", ":Uncomment<CR>")
vim.keymap.set("n", "<leader>nc", ":Uncomment<CR>")
local map = vim.keymap.set

-- Molten execution
map("n", "<leader>mi", ":MoltenInit<CR>", { desc = "Init Molten" })
map("n", "<leader>mx", ":MoltenEvaluateLine<CR>", { desc = "Execute line" })
map("v", "<leader>mx", ":<C-u>MoltenEvaluateVisual<CR>gv", { desc = "Execute visual" })

-- Output management
map("n", "<leader>mo", ":MoltenShowOutput<CR>", { desc = "Show output" })
map("n", "<leader>mh", ":MoltenHideOutput<CR>", { desc = "Hide output" })
