return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("onedark").setup({
      style = "warm",
      colors = {
        -- 배경을 warm 의 #242628 보다 검게 한다. 본문(bg0)과 파일 트리·옆 창(bg_d)을
        -- 같은 색으로 두고, Alacritty 배경도 이 값에 맞춘다
        bg0 = "#1b1c1e",
        bg_d = "#1b1c1e",
        -- 글자가 잘 보이도록 배경 대비를 올린다(괄호 안은 #1b1c1e 대비율)
        fg = "#d0d3d8", -- 본문 (11.4, 원래 #b1b4b9)
        light_grey = "#a5a8ad", -- 보조 글자 (7.2, 원래 #8b8d91)
        grey = "#8c8f94", -- 주석·줄 번호 (5.3, 원래 #646568)
      },
    })
    require("onedark").load()
  end,
}
