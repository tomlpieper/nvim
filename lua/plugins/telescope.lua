return {
  "nvim-telescope/telescope.nvim",
  keys = {
    -- This replaces the default <leader>ff to include hidden files
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files({ hidden = true })
      end,
      desc = "Find Files (Root Dir + Hidden)",
    },
    -- This does the same for the <leader>fF (cwd) version
    {
      "<leader>fF",
      function()
        require("telescope.builtin").find_files({ root = false, hidden = true })
      end,
      desc = "Find Files (cwd + Hidden)",
    },
  },
}
