-- 언어 서버는 mason이 내려받는다. { mason 패키지 이름 = lspconfig 서버 이름 }
local servers = {
  ["html-lsp"] = "html",
  ["css-lsp"] = "cssls",
  ["tailwindcss-language-server"] = "tailwindcss",
  ["typescript-language-server"] = "ts_ls", -- js, ts
  ["lua-language-server"] = "lua_ls",
}

require("mason").setup({ ui = { border = "rounded" } })

-- 없는 서버만 설치
local registry = require("mason-registry")
registry.refresh(function()
  for package in pairs(servers) do
    local ok, pkg = pcall(registry.get_package, package)
    if ok and not pkg:is_installed() then
      pkg:install()
    end
  end
end)

-- nvim 설정 파일에서 vim 전역과 런타임 함수를 알아보게 한다
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.enable(vim.tbl_values(servers))

-- 오류를 줄 끝에 글자로 표시
vim.diagnostic.config({
  virtual_text = { prefix = "■" },
  severity_sort = true,
  float = { border = "rounded" },
})

-- 서버가 붙은 파일에서만 쓰는 키. K(설명), grn(이름 바꾸기), gra(코드 액션)는 nvim 기본 키
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local function map(lhs, rhs, desc)
      vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc })
    end
    map("gd", function() Snacks.picker.lsp_definitions() end, "정의로 이동")
    map("grr", function() Snacks.picker.lsp_references() end, "쓰이는 곳 찾기")
    map("<leader>d", function() Snacks.picker.diagnostics_buffer() end, "이 파일의 오류 목록")
  end,
})
