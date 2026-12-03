-- 설치할 언어. 추가하면 다음 실행 때 자동으로 내려받아 빌드한다
require("nvim-treesitter").install({
  "typescript", "tsx", "javascript", "json", "yaml", "toml",
  "java", "kotlin", "python", "bash", "sql",
  "html", "css", "diff", "gitcommit", "markdown", "markdown_inline",
})

-- 파서가 있는 파일은 treesitter로 색칠하고, 코드 구조대로 접을 수 있게 한다
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    if pcall(vim.treesitter.start, args.buf) then
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
  end,
})
