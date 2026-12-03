local M = {}

local term = { buf = nil, win = nil }

function M.toggle_float()
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_hide(term.win)
    term.win = nil
    return
  end
  local is_new = not (term.buf and vim.api.nvim_buf_is_valid(term.buf))
  if is_new then
    term.buf = vim.api.nvim_create_buf(false, true)
  end
  local w = math.floor(vim.o.columns * 0.8)
  local h = math.floor(vim.o.lines * 0.8)
  term.win = vim.api.nvim_open_win(term.buf, true, {
    relative = "editor",
    width = w,
    height = h,
    col = math.floor((vim.o.columns - w) / 2),
    row = math.floor((vim.o.lines - h) / 2),
    style = "minimal",
    border = "rounded",
  })
  if is_new then
    local buf = term.buf
    vim.fn.jobstart(vim.o.shell, {
      term = true,
      on_exit = function()
        if vim.api.nvim_buf_is_valid(buf) then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
        if term.buf == buf then
          term.buf, term.win = nil, nil
        end
      end,
    })
  end
  vim.cmd.startinsert()
end

return M
