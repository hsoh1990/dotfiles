-- 입력 모드를 벗어나면 영문으로, 다시 들어가면 직전에 쓰던 입력 소스로 되돌린다
require("im_select").setup({
  default_im_select = "com.apple.keylayout.ABC",
  default_command = "im-select",
})
