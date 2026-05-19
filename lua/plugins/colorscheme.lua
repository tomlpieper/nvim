-- lua/plugins/colorscheme.lua
--return {
--  {
--    "AlexvZyl/nordic.nvim",
--    lazy = false,
--    priority = 1000,
--    config = function()
--      require("nordic").load()
--    end,
--  },
--}
--return {
--  {
--    "folke/tokyonight.nvim",
--    lazy = false,
--    priority = 1000,
--    config = function()
--      -- you can set the style here: "storm", "night", "moon", or "day"
--      require("tokyonight").setup({
--        style = "day",
--      })
--      require("tokyonight").load()
--    end,
--  },
--}
return {
  "everviolet/nvim",
  name = "evergarden",
  priority = 999, -- Colorscheme plugin is loaded first before any other plugins
  opts = {
    theme = {
      variant = "fall", -- 'winter'|'fall'|'spring'|'summer'
      accent = "green",
    },
    editor = {
      transparent_background = false,
      sign = { color = "none" },
      float = {
        color = "mantle",
        solid_border = false,
      },
      completion = {
        color = "surface0",
      },
    },
  },
}
