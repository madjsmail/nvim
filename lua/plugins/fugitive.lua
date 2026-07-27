return {
  {
    "tpope/vim-fugitive",
    dependencies = {
      "tpope/vim-rhubarb", -- Optional: GitHub support (GBrowse)
    },
    cmd = { "G", "Git", "Gdiffsplit", "Gread", "Gwrite", "Ggrep", "GMove", "GDelete", "GBrowse" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git Status" },
      { "<leader>gcd", "<cmd>Gdiffsplit<cr>", desc = "Git Diff Split" },
      { "<leader>gm", "<cmd>Gvdiffsplit!<cr>", desc = "Git 3-way Merge (Vertical)" },
      { "<leader>gch", "<cmd>diffget //2<cr>", desc = "Git Accept Left (Target/Local)" },
      { "<leader>gcl", "<cmd>diffget //3<cr>", desc = "Git Accept Right (Merge/Remote)" },
      { "<leader>gcw", "<cmd>Gwrite<cr>", desc = "Git Write (Stage/Resolve)" },
      { "<leader>gb", "<cmd>Git blame<cr>", desc = "Git Blame" },
    },
  },
}
