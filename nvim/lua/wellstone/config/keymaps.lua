local map = vim.keymap.set
local terminal = require("wellstone.utils.terminal")

-- 터미널
map("n", "<leader>tt", terminal.toggle_float, { desc = "플로팅 터미널" })
map("n", "<leader>ts", "<cmd>botright 15split | terminal<cr><cmd>startinsert<cr>", { desc = "아래 터미널" })
map("n", "<leader>tv", "<cmd>vsplit | terminal<cr><cmd>startinsert<cr>", { desc = "오른쪽 터미널" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "터미널에서 일반 모드로" })
