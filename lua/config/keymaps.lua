-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
local map = vim.keymap.set
-- Custom Telescope split
map("n", "\\\\", function()
  require("telescope.builtin").find_files({
    attach_mappings = function(_, map_tel)
      map_tel("i", "<cr>", function(prompt_bufnr)
        local content = require("telescope.actions.state").get_selected_entry()
        require("telescope.actions").close(prompt_bufnr)
        vim.cmd("vsplit " .. content.value)
      end)
      return true
    end,
  })
end, { desc = "Fuzzy find files in vsplit" })
-- General Utility
map({ "n", "v" }, "d", '"_d', { noremap = true })
map("n", "<C-w>", "<cmd>close<cr>", { desc = "Close Window" })
map("n", "<leader>z", ":ZenMode<CR>", { silent = true })
-- Resize window using <ctrl> plus arrow keys
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
-------------------------------------------------------------------------------
-- MOLTEN / JUPYTER KEYMAPS
-------------------------------------------------------------------------------
-- Initialize / attach kernel
map("n", "<leader>mi", ":MoltenInit<CR>", { desc = "Molten: Init kernel", silent = true })
map("n", "<leader>md", ":MoltenDeinit<CR>", { desc = "Molten: Deinit kernel", silent = true })

-- Run cells
map("n", "<leader>mr", ":MoltenEvaluateOperator<CR>", { desc = "Molten: Run operator", silent = true })
map("n", "<leader>ml", ":MoltenEvaluateLine<CR>", { desc = "Molten: Run line", silent = true })
map("n", "<leader>mc", ":MoltenReevaluateCell<CR>", { desc = "Molten: Re-run cell", silent = true })
map("n", "<leader>ma", ":MoltenRunAll<CR>", { desc = "Molten: Run all cells", silent = true })
map("v", "<leader>mr", ":<C-u>MoltenEvaluateVisual<CR>gv", { desc = "Molten: Run selection", silent = true })

-- Output window
map("n", "<leader>mo", ":noautocmd MoltenEnterOutput<CR>", { desc = "Molten: Enter output window", silent = true })
map("n", "<leader>mh", ":MoltenHideOutput<CR>", { desc = "Molten: Hide output", silent = true })
map("n", "<leader>ms", ":MoltenShowOutput<CR>", { desc = "Molten: Show output", silent = true })

-- Notebook import / export (.ipynb)
map("n", "<leader>mI", ":MoltenImportOutput<CR>", { desc = "Molten: Import .ipynb output", silent = true })
map("n", "<leader>mE", ":MoltenExportOutput!<CR>", { desc = "Molten: Export to .ipynb", silent = true })

-- Cell navigation (requires molten or a helper like quarto-nvim)
map("n", "[c", ":MoltenPrev<CR>", { desc = "Molten: Prev cell", silent = true })
map("n", "]c", ":MoltenNext<CR>", { desc = "Molten: Next cell", silent = true })
