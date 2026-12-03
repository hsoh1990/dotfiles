-- 주석 속 TODO, FIXME, NOTE 등을 색으로 강조한다 (뒤에 콜론이 있어야 인식)
require("todo-comments").setup({
  signs = false,
  colors = {
    error = { "#e0796b" },
    warning = { "#e2b76f" },
    info = { "#86a8cc" },
    hint = { "#a3b88a" },
    default = { "#c9a0c4" },
    test = { "#86b8b0" },
  },
})
