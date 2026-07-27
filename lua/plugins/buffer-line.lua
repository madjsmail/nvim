return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  keys = {
    { "gt", "<cmd>BufferLinePick<CR>", desc = "Pick a visible tab" },
  },
  opts = {
    options = {
      mode = "buffers",
      offsets = {
        { filetype = "snacks_layout_box" },
      },
    },
    highlights = {
      buffer_selected = {
        italic = false,
      },
      indicator_selected = {
        fg = { attribute = "fg", highlight = "Function" },
        italic = false,
      },
    },
  },
}
