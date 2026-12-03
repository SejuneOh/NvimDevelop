return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("onedark").setup({
      style = "warm",
      colors = {
        -- 배경을 warm 보다 한 단계 밝은 회색으로 올린다. 단계 사이 간격은 warm 그대로 두어
        -- 현재 줄·선택 영역·파일 트리가 본문과 구분되게 한다. Alacritty 배경은 bg0 에 맞춘다
        bg_d = "#292b2d", -- 파일 트리·옆 창 (원래 #242628)
        bg0 = "#313235", -- 본문 (원래 #2c2d30)
        bg1 = "#3a3c40", -- 현재 줄 (원래 #35373b)
        bg2 = "#43454a", -- 원래 #3e4045
        bg3 = "#45474c", -- 선택 영역 (원래 #404247)
        -- 글자가 잘 보이도록 배경 대비를 올린다(괄호 안은 #313235 대비율)
        fg = "#d0d3d8", -- 본문 (8.5, 원래 #b1b4b9)
        light_grey = "#a5a8ad", -- 보조 글자 (5.4, 원래 #8b8d91)
        grey = "#9ea1a6", -- 주석·줄 번호 (5.0, 원래 #646568)
        red = "#e87882", -- 오류·키워드 (4.5, 원래 #e16d77 은 4.1)
        purple = "#c888dc", -- (4.9, 원래 #c27fd7 은 4.5 미만)
        -- 비교 화면 줄 배경. 원래 값은 #2c2d30 기준이라 새 배경과 거의 같은 색이 된다
        diff_add = "#3c4834", -- 추가된 줄 (원래 #32352f)
        diff_delete = "#4f3437", -- 삭제된 줄 (원래 #342f2f)
        diff_change = "#2a4258", -- 바뀐 줄 (원래 #203444)
        diff_text = "#375a77", -- 바뀐 줄 안의 바뀐 글자 (원래 #32526c)
      },
    })
    require("onedark").load()
  end,
}
