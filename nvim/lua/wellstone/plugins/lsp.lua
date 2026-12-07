-- 언어 서버는 mason이 내려받는다. { mason 패키지 이름 = lspconfig 서버 이름 }
local servers = {
  ["html-lsp"] = "html",
  ["css-lsp"] = "cssls",
  ["tailwindcss-language-server"] = "tailwindcss",
  ["typescript-language-server"] = "ts_ls", -- js, ts
  ["lua-language-server"] = "lua_ls",
  ["eslint-lsp"] = "eslint", -- 프로젝트의 eslint 규칙 위반을 오류로 표시
}

-- 설치만 하고 여기서 켜지는 않는 것 (Java 서버는 plugins/java.lua가 프로젝트별로 띄운다)
local install_only = { "jdtls" }

require("mason").setup({ ui = { border = "rounded" } })

-- 없는 서버만 설치
local registry = require("mason-registry")
registry.refresh(function()
  local packages = vim.list_extend(vim.tbl_keys(servers), install_only)
  for _, package in ipairs(packages) do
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
    map("K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "커서 아래 설명 보기")
    map("gd", function() Snacks.picker.lsp_definitions() end, "정의로 이동")
    map("grr", function() Snacks.picker.lsp_references() end, "쓰이는 곳 찾기")
    map("<leader>d", function() Snacks.picker.diagnostics_buffer() end, "이 파일의 오류 목록")

    -- import 정리 (js, ts). 서버에 종류별 수정을 요청해 차례로 적용한다
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client.name == "ts_ls" then
      local function source_action(kinds)
        return function()
          for _, kind in ipairs(kinds) do
            local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
            params.context = { only = { kind }, diagnostics = {} }
            local res = client:request_sync("textDocument/codeAction", params, 3000, args.buf)
            for _, action in ipairs(res and res.result or {}) do
              if action.edit then
                vim.lsp.util.apply_workspace_edit(action.edit, client.offset_encoding)
              end
            end
          end
        end
      end
      map("<leader>ci", source_action({ "source.addMissingImports.ts" }), "빠진 import 전부 추가")
      map(
        "<leader>co",
        source_action({ "source.removeUnusedImports.ts", "source.organizeImports" }),
        "안 쓰는 import 삭제·정렬"
      )
    end
  end,
})
