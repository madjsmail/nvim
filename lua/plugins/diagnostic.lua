return {
  'rachartier/tiny-inline-diagnostic.nvim',
  event = "LspAttach", -- Load when LSP connects
  priority = 1000,     -- Load early
  config = function()
    require('tiny-inline-diagnostic').setup({
      options = {
        -- Show all diagnostics on the current cursor line
        show_all_diags_on_cursorline = true, 
        
        -- Enable multi-line error displays
        multilines = {
          enabled = true,
          always_show = false, -- Only show on current line to reduce clutter
        },
        
        -- Show where the error is coming from (e.g., rust-analyzer)
        show_source = {
          enabled = true,
        },
      }
    })
  end
}

