return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    build = ":UpdateRemotePlugins",
    dependencies = { "3rd/image.nvim" },
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_output_virt_lines = true
      vim.g.molten_virt_text_output = true
      vim.g.molten_auto_open_output = false
      vim.g.molten_cell_highlight = true
      vim.g.molten_use_border_highlights = true
    end,
  },

  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- change to "ueberzug" if not using kitty/ghostty
      max_width = 100,
      max_height = 12,
    },
  },

  {
    "quarto-dev/quarto-nvim",
    dependencies = { "jmbuhr/otter.nvim" },
    opts = {
      lspFeatures = {
        languages = { "python" },
        chunks = "all",
        diagnostics = { enabled = true },
        completion = { enabled = true },
      },
    },
  },

{
  "GCBallesteros/jupytext.nvim",
  lazy = false,
  opts = {
    custom_language_formatting = {
      python = {
        extension = "py",
        style = "percent",
        force_ft = "python",
      },
    },
  },
},
}
