return {
  -- mini.statusline
  {
    "echasnovski/mini.statusline",
    version = "*",
    opts = { use_icons = true },
    init = function()
      vim.o.showmode = false
    end,
  },

  -- mini.comment
  { "echasnovski/mini.comment", version = "*", opts = {} },

  -- mini.snippets
  { "echasnovski/mini.snippets", version = "*", opts = {} },


  -- mini.diff
  {
    "echasnovski/mini.diff",
    version = "*",
    opts = {
      view = {
        style = "sign",
        signs = {
          add = "▎",
          change = "▎",
          delete = "➤",
        },
      },
    },
  },

  -- Other mini modules
  { "echasnovski/mini.ai", version = "*", opts = {} },
  { "echasnovski/mini.move", version = "*", opts = {} },
  { "echasnovski/mini.surround", version = "*", opts = {} },
  { "echasnovski/mini.cursorword", version = "*", opts = {} },
  { "echasnovski/mini.indentscope", version = "*", opts = {} },
  { "echasnovski/mini.pairs", version = "*", opts = {} },
  {
    "echasnovski/mini.trailspace",
    version = "*",
    opts = {},
    config = function(_, opts)
      require("mini.trailspace").setup(opts)
      vim.api.nvim_create_autocmd("BufWritePre", {
        callback = function()
          require("mini.trailspace").trim()
        end,
      })
    end,
  },
  { "echasnovski/mini.bufremove", version = "*", opts = {} },
  { "echasnovski/mini.notify", version = "*", opts = {} },
}
