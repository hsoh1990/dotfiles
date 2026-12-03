-- 설치할 언어. 추가하면 다음 실행 때 자동으로 내려받아 빌드한다
require("nvim-treesitter").install({
  "typescript", "tsx", "javascript", "json", "yaml", "toml",
  "java", "kotlin", "python", "bash", "sql",
  "html", "css", "diff", "gitcommit", "markdown", "markdown_inline",
})

-- 파서가 있는 파일은 treesitter로 색칠
vim.api.nvim_create_autocmd("FileType", {
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
