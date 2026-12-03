-- 접힌 줄을 `type Foo = {...}` 모양으로 보여준다. 첫 줄의 문법 색은 그대로 둔다.
local M = {}

local OPEN = { ["{"] = true, ["("] = true, ["["] = true }

-- 한 줄을 treesitter 색이 입혀진 조각 목록으로 바꾼다
local function highlighted(buf, row, line)
  local hls = {}
  local ok, parser = pcall(vim.treesitter.get_parser, buf)
  if ok and parser then
    parser:for_each_tree(function(tree, ltree)
      local lang = ltree:lang()
      local query = vim.treesitter.query.get(lang, "highlights")
      if not query then
        return
      end
      for id, node in query:iter_captures(tree:root(), buf, row, row + 1) do
        local name = query.captures[id]
        if name:sub(1, 1) ~= "_" and name ~= "spell" and name ~= "conceal" then
          local sr, sc, er, ec = node:range()
          local from = sr < row and 0 or sc
          local to = er > row and #line or ec
          for col = from, to - 1 do
            hls[col] = "@" .. name .. "." .. lang
          end
        end
      end
    end)
  end

  local chunks = {}
  local start = 0
  for col = 1, #line do
    if col == #line or hls[col] ~= hls[start] then
      table.insert(chunks, { line:sub(start + 1, col), hls[start] or "Normal" })
      start = col
    end
  end
  return chunks
end

function M.render(buf, first, last)
  local line = vim.api.nvim_buf_get_lines(buf, first - 1, first, false)[1] or ""
  line = line:gsub("\t", string.rep(" ", vim.bo[buf].tabstop)):gsub("%s+$", "")
  local closing = vim.trim(vim.api.nvim_buf_get_lines(buf, last - 1, last, false)[1] or "")

  local opener = line:sub(-1)
  if OPEN[opener] and closing:match("^[%]%)}]") then
    local chunks = highlighted(buf, first - 1, line:sub(1, -2))
    table.insert(chunks, { opener .. "..." .. closing:sub(1, 1), "FoldDots" })
    table.insert(chunks, { closing:sub(2), "Delimiter" })
    return chunks
  end

  local chunks = highlighted(buf, first - 1, line)
  table.insert(chunks, { " ", "Normal" })
  table.insert(chunks, { "...", "FoldDots" })
  return chunks
end

function M.get()
  return M.render(vim.api.nvim_get_current_buf(), vim.v.foldstart, vim.v.foldend)
end

return M
