return plugin {
  src = "catppuccin/nvim",
  name = "catppuccin",
  opts = {
    -- Neovide has no kitty behind it to show through
    transparent_background = not vim.g.neovide,
    custom_highlights = function(colors)
      return {
        BufferLineSeparator = { fg = colors.base, bg = colors.base },
        BufferLineSeparatorVisible = { fg = colors.base, bg = colors.base },
        BufferLineSeparatorSelected = { fg = colors.base, bg = colors.base },

        NoicePopup = { fg = colors.text, bg = colors.base },
        NoicePopupBorder = { fg = colors.text, bg = colors.base },
      }
    end,
  },
}
