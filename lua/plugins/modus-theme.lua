return {
  "miikanissi/modus-themes.nvim",
  lazy = false,
  opts = {
    -- Theme comes in two styles `modus_operandi` and `modus_vivendi`
    -- `auto` will automatically set style based on background set with vim.o.background
    style = "auto",
    variant = "default", -- Theme comes in four variants `default`, `tinted`, `deuteranopia`, and `tritanopia`
    transparent = false, -- Transparent background (as supported by the terminal)
    dim_inactive = false, -- "non-current" windows are dimmed
    hide_inactive_statusline = false, -- Hide statuslines on inactive windows. Works with the standard **StatusLine**, **LuaLine** and **mini.statusline**
    line_nr_column_background = true, -- Distinct background colors in line number column. `false` will disable background color and fallback to Normal background
    sign_column_background = true, -- Distinct background colors in sign column. `false` will disable background color and fallback to Normal background
    styles = {
      -- Style to be applied to different syntax groups
      -- Value is any valid attr-list value for `:help nvim_set_hl`
      comments = { italic = true },
      keywords = { italic = true },
      functions = {},
      variables = {},
    },

    --- You can override specific color groups to use other groups or a hex color
    --- Function will be called with a ColorScheme table
    --- Refer to `extras/lua/modus_operandi.lua` or `extras/lua/modus_vivendi.lua` for the ColorScheme table
    ---@param colors ColorScheme
    on_colors = function(colors) end,
    --- You can override specific highlights to use other groups or a hex color
    --- Function will be called with a Highlights and ColorScheme table
    --- Refer to `extras/lua/modus_operandi.lua` or `extras/lua/modus_vivendi.lua` for the Highlights and ColorScheme table
    ---@param hl Highlights
    ---@param c ColorScheme
    on_highlights = function(hl, c)
      local config = require("modus-themes.config")
      local style = config.is_light() and "modus_operandi" or "modus_vivendi"
      if style == "modus_operandi" then
        hl.CursorLine = { bg = "#f8f8f8" }
        hl.LineNr = { bg = "#ffffff" }
        hl.LineNrAbove = { bg = "#ffffff" }
        hl.LineNrBelow = { bg = "#ffffff" }
        hl.CursorLineNr = { bg = "#f8f8f8" }
      end
      if style == "modus_vivendi" then
        hl.CursorLine = { bg = "#222222" }
        hl.LineNr = { bg = "#000000" }
        hl.LineNrAbove = { bg = "#000000" }
        hl.LineNrBelow = { bg = "#000000" }
        hl.CursorLineNr = { bg = "#222222" }
      end
    end,
  },
}
