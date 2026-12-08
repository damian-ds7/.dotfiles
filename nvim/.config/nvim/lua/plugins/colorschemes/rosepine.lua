return plugin {
  src = "rose-pine/neovim",
  name = "rose-pine",
  opts = {
    -- Neovide has no kitty behind it to show through
    styles = { transparency = not vim.g.neovide },
    highlight_groups = {
      TelescopeSelection = { fg = "text", bg = "highlight_med", inherit = false },
      TelescopeSelectionCaret = { fg = "rose", bg = "highlight_med" },
      StatusLineTerm = { fg = "base", bg = "base" },
    },
  },
}
