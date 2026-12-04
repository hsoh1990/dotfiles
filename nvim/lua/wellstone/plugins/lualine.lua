-- Wellstone Warm 색 (colors/wellstone-warm.lua와 같은 값)
local c = {
  bg_dark = "#1f1e1d",
  sel = "#3a3936",
  dim = "#8a877f",
  white = "#c2c0b6",
  fg = "#e5e3da",
  red = "#e0796b",
  green = "#a3b88a",
  yellow = "#e2b76f",
  blue = "#86a8cc",
  magenta = "#c9a0c4",
  cyan = "#86b8b0",
}

local function mode(color)
  return {
    a = { fg = c.bg_dark, bg = color, gui = "bold" },
    b = { fg = c.fg, bg = c.sel },
    c = { fg = c.white, bg = c.bg_dark },
  }
end

local theme = {
  normal = mode(c.blue),
  insert = mode(c.green),
  visual = mode(c.magenta),
  replace = mode(c.red),
  command = mode(c.yellow),
  terminal = mode(c.cyan),
  inactive = {
    a = { fg = c.dim, bg = c.bg_dark },
    b = { fg = c.dim, bg = c.bg_dark },
    c = { fg = c.dim, bg = c.bg_dark },
  },
}

require("lualine").setup({
  options = {
    theme = theme,
    icons_enabled = require("wellstone.utils.icons"),
    globalstatus = true,
    section_separators = "",
    component_separators = "",
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch" },
    lualine_c = {
      {
        "diff",
        diff_color = {
          added = { fg = c.green },
          modified = { fg = c.blue },
          removed = { fg = c.red },
        },
      },
      { "filename", path = 1 },
    },
    lualine_x = { { "filetype", colored = false, color = { fg = c.dim } } },
    lualine_y = { "location" },
    lualine_z = { "progress" },
  },
})
