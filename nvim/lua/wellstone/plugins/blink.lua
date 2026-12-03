require("blink.cmp").setup({
  -- Enter로 선택, Ctrl+j/k로 후보 이동
  keymap = {
    preset = "enter",
    ["<C-j>"] = { "select_next", "fallback" },
    ["<C-k>"] = { "select_prev", "fallback" },
  },
  completion = {
    menu = { border = "rounded" },
    documentation = { auto_show = true, window = { border = "rounded" } },
  },
  -- 명령줄(:) 완성은 noice가 그리는 기본 목록을 그대로 쓴다
  cmdline = { enabled = false },
})
