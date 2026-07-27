return {
  { "folke/tokyonight.nvim" },
  { "catppuccin/nvim" },
  { "ellisonleao/gruvbox.nvim" },
  { "brenoprata10/nvim-highlight-colors" },
  {
    "Shatur/neovim-ayu",
    lazy = false, -- Load the theme during startup
    priority = 1000, -- Ensure it loads before other plugins
    config = function()
      require("ayu").setup({
        mirage = false, -- Set to true to use 'mirage' variant
        terminal = true, -- Let terminal manage its own colors
        overrides = {}, -- Use this to override specific highlight groups
      })
      vim.cmd.colorscheme("ayu")
    end,
  },

}

