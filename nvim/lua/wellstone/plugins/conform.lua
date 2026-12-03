-- 저장할 때 prettier로 정리한다. 프로젝트에 prettier 설정이 있을 때만 동작한다
local prettier = { "prettier" }

require("conform").setup({
  formatters_by_ft = {
    javascript = prettier,
    javascriptreact = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    css = prettier,
    scss = prettier,
    html = prettier,
    json = prettier,
    jsonc = prettier,
  },
  formatters = {
    prettier = { require_cwd = true },
  },
  format_on_save = function()
    if vim.g.format_on_save == false then
      return
    end
    return { timeout_ms = 3000 }
  end,
})
