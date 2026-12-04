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

-- 전체 선택 (복사는 y, 시스템 클립보드로 들어감)
map({ "n", "x", "i" }, "<C-a>", "<Esc>ggVG", { desc = "전체 선택" })

-- 명령줄 완성 목록 이동
map("c", "<C-j>", "<C-n>", { desc = "완성 목록 아래로" })
map("c", "<C-k>", "<C-p>", { desc = "완성 목록 위로" })

-- 열린 파일
map("n", "<leader>b", function() Snacks.picker.buffers() end, { desc = "열린 파일 목록" })
map("n", "<leader>x", function() Snacks.bufdelete() end, { desc = "현재 파일 닫기" })

-- 포매터 (conform.nvim)
map("n", "<leader>cf", function() require("conform").format() end, { desc = "지금 코드 정리 (prettier)" })
map("n", "<leader>cF", function()
  vim.g.format_on_save = vim.g.format_on_save == false
  vim.notify("저장할 때 자동 정리: " .. (vim.g.format_on_save and "켜짐" or "꺼짐"))
end, { desc = "저장할 때 자동 정리 켜기/끄기" })

-- 창 분할·닫기
map("n", "<leader>ws", "<cmd>split<cr>", { desc = "아래로 분할" })
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "오른쪽으로 분할" })
map("n", "<leader>wx", "<cmd>close<cr>", { desc = "현재 창 닫기" })
map("n", "<leader>wo", "<cmd>only<cr>", { desc = "현재 창만 남기기" })

-- 파일 탐색기: 트리(snacks.nvim), 폴더 편집(oil.nvim)
map("n", "<leader>e", function()
  Snacks.explorer({ layout = { preset = "default" }, auto_close = true })
end, { desc = "파일 탐색기 (트리)" })
map("n", "<leader>E", function() require("oil").toggle_float() end, { desc = "파일 탐색기 (oil, 폴더 편집)" })

-- 피커 (snacks.nvim)
map("n", "<leader>o", function() Snacks.picker.files() end, { desc = "파일 찾기" })
map("n", "<leader>f", function() Snacks.picker.grep() end, { desc = "내용 검색" })
map("n", "<leader>r", function() Snacks.picker.recent() end, { desc = "최근 파일" })
map("n", "<leader>T", function() Snacks.picker.todo_comments() end, { desc = "TODO 목록" })

-- git 변경 (gitsigns.nvim)
map("n", "<leader>gj", function() require("gitsigns").nav_hunk("next") end, { desc = "다음 변경으로" })
map("n", "<leader>gk", function() require("gitsigns").nav_hunk("prev") end, { desc = "이전 변경으로" })
map("n", "<leader>gd", function() require("gitsigns").preview_hunk() end, { desc = "변경 미리보기" })
map("n", "<leader>gr", function() require("gitsigns").reset_hunk() end, { desc = "이 변경 되돌리기" })
map("n", "<leader>gb", function() require("gitsigns").blame_line({ full = true }) end, { desc = "이 줄을 고친 커밋 보기" })

-- diff 뷰어 (diffview.nvim): 바뀐 파일 전체 비교
map("n", "<leader>gD", function()
  if require("diffview.lib").get_current_view() then
    vim.cmd.DiffviewClose()
  else
    vim.cmd.DiffviewOpen()
  end
end, { desc = "diff 뷰어 열기/닫기" })

-- lazygit (snacks.nvim)
map("n", "<leader>gg", function() require("wellstone.utils.lazygit").open() end, { desc = "lazygit 열기" })

-- 마크다운 렌더링 (render-markdown.nvim)
map("n", "<leader>m", "<cmd>RenderMarkdown toggle<cr>", { desc = "마크다운 렌더링 켜기/끄기" })
