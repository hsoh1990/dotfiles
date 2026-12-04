local icons = require("wellstone.utils.icons")

require("noice").setup({
  -- 아이콘 글자를 못 그리는 터미널에서는 입력창 아이콘을 일반 글자로
  cmdline = not icons and {
    format = {
      cmdline = { icon = ":" },
      search_down = { icon = "/" },
      search_up = { icon = "?" },
      filter = { icon = "$" },
      lua = { icon = "lua" },
      help = { icon = "?" },
      input = { icon = ">" },
    },
  } or nil,
  presets = {
    long_message_to_split = true,
    lsp_doc_border = true,
  },
})
