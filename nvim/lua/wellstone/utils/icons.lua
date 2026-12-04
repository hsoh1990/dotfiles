-- 아이콘 글자(Nerd Font)를 그릴 수 있는 터미널인지. Ghostty는 내장하고 있어서 된다.
-- 다른 터미널에서 켜려면 NERD_FONT=1 환경 변수를 준다.
return vim.env.TERM_PROGRAM == "ghostty" or vim.env.NERD_FONT == "1"
