local wk = require("which-key")

wk.setup({
  preset = "helix",
  icons = { mappings = false },
})

-- 묶음 이름
wk.add({
  { "<leader>c", group = "코드" },
  { "<leader>g", group = "git" },
  { "<leader>t", group = "터미널" },
  { "<leader>w", group = "창" },
})

-- 기본 z 키 설명 (which-key 내장 설명이 영어라 한글로 덮어쓴다)
wk.add({
  { "za", desc = "커서 위치 접기/펼치기" },
  { "zA", desc = "커서 위치 안쪽까지 전부 접기/펼치기" },
  { "zc", desc = "커서 위치 접기" },
  { "zC", desc = "커서 위치 안쪽까지 전부 접기" },
  { "zo", desc = "커서 위치 펼치기" },
  { "zO", desc = "커서 위치 안쪽까지 전부 펼치기" },
  { "zM", desc = "파일 전체 접기" },
  { "zR", desc = "파일 전체 펼치기" },
  { "zm", desc = "한 단계 더 접기" },
  { "zr", desc = "한 단계 더 펼치기" },
  { "zi", desc = "접기 기능 켜기/끄기" },
  { "zx", desc = "접기 다시 계산" },
  { "zv", desc = "커서 줄이 보이게 펼치기" },
  { "zd", desc = "커서 위치 접기 정의 삭제" },
  { "zD", desc = "커서 위치 접기 정의 전부 삭제" },
  { "zE", desc = "파일의 접기 정의 전부 삭제" },
  { "zz", desc = "커서 줄을 화면 가운데로" },
  { "zt", desc = "커서 줄을 화면 맨 위로" },
  { "z<CR>", desc = "커서 줄을 화면 맨 위로" },
  { "zb", desc = "커서 줄을 화면 맨 아래로" },
  { "zs", desc = "커서 칸을 화면 왼쪽 끝으로" },
  { "ze", desc = "커서 칸을 화면 오른쪽 끝으로" },
  { "zH", desc = "화면 반만큼 왼쪽으로 스크롤" },
  { "zL", desc = "화면 반만큼 오른쪽으로 스크롤" },
  { "z=", desc = "맞춤법 교정 후보" },
  { "zg", desc = "맞춤법 사전에 단어 추가" },
  { "zw", desc = "단어를 틀린 맞춤법으로 표시" },
})

-- LSP 기본 키 설명
wk.add({
  { "K", desc = "커서 아래 설명 보기" },
  { "grn", desc = "이름 바꾸기" },
  { "gra", desc = "코드 액션 (자동 수정 제안)" },
  { "gri", desc = "구현으로 이동" },
  { "grt", desc = "타입 정의로 이동" },
  { "]d", desc = "다음 오류로" },
  { "[d", desc = "이전 오류로" },
})
