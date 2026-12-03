local map = vim.keymap.set
local terminal = require("wellstone.utils.terminal")

-- 터미널
map("n", "<leader>tt", terminal.toggle_float, { desc = "플로팅 터미널" })
map("n", "<leader>ts", "<cmd>botright 15split | terminal<cr><cmd>startinsert<cr>", { desc = "아래 터미널" })
map("n", "<leader>tv", "<cmd>vsplit | terminal<cr><cmd>startinsert<cr>", { desc = "오른쪽 터미널" })
map("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "터미널에서 일반 모드로" })

-- 창 이동 (터미널 모드 포함)
for _, key in ipairs({ "h", "j", "k", "l" }) do
  map({ "n", "t" }, "<C-" .. key .. ">", "<cmd>wincmd " .. key .. "<cr>", { desc = "창 이동 " .. key })
end

-- 창 분할·닫기
map("n", "<leader>ws", "<cmd>split<cr>", { desc = "아래로 분할" })
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "오른쪽으로 분할" })
map("n", "<leader>wx", "<cmd>close<cr>", { desc = "현재 창 닫기" })
map("n", "<leader>wo", "<cmd>only<cr>", { desc = "현재 창만 남기기" })

-- 파일 탐색기 (oil.nvim)
map("n", "<leader>e", function()
  if vim.bo.filetype == "oil" then
    require("oil").close()
  else
    vim.cmd.Oil()
  end
end, { desc = "파일 탐색기 열기/닫기" })

-- 피커 (snacks.nvim) — 키는 임시
map("n", "<leader>o", function() Snacks.picker.files() end, { desc = "파일 찾기" })
map("n", "<leader>f", function() Snacks.picker.grep() end, { desc = "내용 검색" })
map("n", "<leader>r", function() Snacks.picker.recent() end, { desc = "최근 파일" })
