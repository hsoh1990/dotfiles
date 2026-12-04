-- snacks.nvim은 기능 묶음이다. 여기서 켠 것만 동작한다.
local icons = require("wellstone.utils.icons")

require("snacks").setup({
  picker = { enabled = true, icons = { files = { enabled = icons } } },
  lazygit = { enabled = true },
  image = { enabled = true },
  statuscolumn = { enabled = true, folds = { open = true } },
  indent = { enabled = true, animate = { enabled = false } },
})
