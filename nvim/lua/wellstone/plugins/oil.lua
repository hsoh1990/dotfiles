local icons = require("wellstone.utils.icons")

require("oil").setup({
  columns = icons and { "icon" } or {},
  view_options = {
    show_hidden = true,
  },
  float = {
    max_width = 0.8,
    max_height = 0.8,
    border = "rounded",
  },
  keymaps = {
    ["<Esc>"] = { "actions.close", mode = "n" },
    -- 피커처럼 Ctrl+j/k로 위아래 이동
    ["<C-j>"] = { callback = function() vim.cmd.normal({ "j", bang = true }) end, mode = "n", desc = "아래로" },
    ["<C-k>"] = { callback = function() vim.cmd.normal({ "k", bang = true }) end, mode = "n", desc = "위로" },
    -- 창 이동 키(Ctrl+h/l)와 겹치는 oil 기본 키는 끈다
    ["<C-h>"] = false,
    ["<C-l>"] = false,
  },
})
