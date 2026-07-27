return {
  {
    "neovim/nvim-lspconfig",
  },
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {
      automatic_enable = false,
      ensure_installed = {
        -- Core / Utilities
        "lua_ls",
        "rust_analyzer",

        -- Web Dev (JS/TS, Markup, Styling, Frameworks)
        "ts_ls",        -- TypeScript / JavaScript
        "svelte",       -- Svelte
        "html",         -- HTML
        "cssls",        -- CSS / SCSS / LESS
        "tailwindcss",  -- Tailwind CSS
        "emmet_ls",     -- Emmet auto-completion
        "jsonls",       -- JSON
        "eslint",       -- ESLint
      },
    },
    config = function(_, opts)
      require("mason-lspconfig").setup(opts)
      vim.lsp.enable({
        "lua_ls",
        "rust_analyzer",
        "ts_ls",
        "svelte",
        "html",
        "cssls",
        "tailwindcss",
        "emmet_ls",
        "jsonls",
        "eslint",
      })
    end,
  },
}
