local M = {}

-- lazygit을 플로팅으로 띄우고, 터미널 전역 키와 충돌하는 키를 이 창에서만 바꾼다
function M.open()
  local win = Snacks.lazygit()
  local buf = win and win.buf
  if not buf then
    return
  end
  local function send(lhs, rhs)
    vim.keymap.set("t", lhs, rhs, { buffer = buf, nowait = true })
  end
  send("<Esc>", "<Esc>") -- Esc Esc 대기 없이 바로 lazygit에 전달
  send("<C-j>", "j")
  send("<C-k>", "k")
  send("<C-h>", "h")
  send("<C-l>", "l")
end

return M
