return {
  "ninetyfive-gg/ninetyfive.nvim",
  version = "*",
  dependencies = {
    "L3MON4D3/LuaSnip",
    "hrsh7th/nvim-cmp",
  },
  config = function()
    local ninetyfive = require("ninetyfive")

    ninetyfive.setup({
      enable_on_startup = true,
      debug = false,
      server = "wss://api.ninetyfive.gg",
      mappings = {
        accept = "<Tab>",
        accept_word = "<C-h>",
        accept_line = "<C-j>",
        reject = "<C-w>",
      },
      indexing = {
        mode = "ask",
        cache_consent = true,
      },
    })

    -- 💡 Toggle Ninetyfive AI on/off dynamically with <leader>ai
    vim.keymap.set("n", "<leader>ai", function()
      ninetyfive.toggle()
      -- Optional: Prints the status in the command line so you know it worked
      print("Ninetyfive AI toggled!")
    end, { desc = "Toggle Ninetyfive AI" })
  end,
}
