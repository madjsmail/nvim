return {
  {
    "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- required for file icons
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle Neo-tree" },
    { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Focus Neo-tree" },
    { "<leader>be", "<cmd>Neotree buffers reveal <cr>", desc = "Buffer Explorer (Float)" },
    { "<leader>ge", "<cmd>Neotree git_status reveal <cr>", desc = "Git Status Explorer" },
  },
  opts = {
    close_if_last_window = false, -- Close Neo-tree if it is the last window left
    popup_border_style = "rounded",
    enable_git_status = true,
    enable_diagnostics = true,
    open_files_do_not_replace_types = { "terminal", "trouble", "qf" },
    
    filesystem = {
      filtered_items = {
        visible = false, -- hide dotfiles by default
        hide_dotfiles = true,
        hide_gitignored = false,
        hide_by_name = {
          ".git",
          "node_modules",
        },
      },
      bind_to_cwd=true,
      follow_current_file = {
        enabled = true, -- Automatically reveal the currently active file in the tree
        leave_dirs_open = true,
      },
      use_libuv_file_watcher = true, -- Automatically reload tree when files change
    },
    
    window = {
      position = "right",
      width = 30,
      mapping_options = {
        noremap = true,
        nowait = true,
      },
      mappings = {
        ["<C-h>"]= "none",
        ["<space>"] = "none", -- Unbind space so it doesn't conflict with leader
        ["l"] = "open",       -- Open file or directory
        ["h"] = "close_node",  -- Close directory node
        ["v"] = "open_vsplit", -- Open in vertical split
        ["s"] = "open_split",  -- Open in horizontal split
        ["a"] = {
          "add",
          config = {
            show_path = "relative", -- "none", "relative", or "absolute"
          },
        },
        ["d"] = "delete",
        ["r"] = "rename",
        ["c"] = "copy",
        ["m"] = "move",
        ["q"] = "close_window",
        ["R"] = "refresh",
        ["?"] = "show_help",
      },
    },
    
    default_component_configs = {
      indent = {
        with_expanders = true, -- Show indent markers and expanders (+ / -)
        expander_collapsed = "",
        expander_expanded = "",
      },
      git_status = {
        symbols = {
          -- Change string symbols to your liking or Nerd Font icons
          added     = "✚",
          modified  = "",
          deleted   = "✖",
          renamed   = "󰁕",
          untracked = "",
          ignored   = "",
          unstaged  = "󰄱",
          staged    = "",
          conflict  = "",
        },
      },
    },
  },
  },
  {
    "Crysthamus/nvim-file-operations",
    -- branch = "compat" -- if you are on Neovim <= 0.10
    dependencies = {
      "nvim-neo-tree/neo-tree.nvim", -- makes sure that this loads after Neo-tree.
    },
    config = function()
      require("nvim-file-operations").setup()
    end,
  },
  {
    "s1n7ax/nvim-window-picker",
    version = "2.*",
    config = function()
      require("window-picker").setup({
        filter_rules = {
          include_current_win = false,
          autoselect_one = false,
          -- filter using buffer options
          bo = {
            -- if the file type is one of following, the window will be ignored
            filetype = { "neo-tree", "neo-tree-popup", "notify" },
            -- if the buffer type is one of following, the window will be ignored
            buftype = { "terminal", "quickfix" },
          },
        },
      })
    end,
  },
}
