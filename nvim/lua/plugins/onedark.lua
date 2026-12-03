return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("onedark").setup({
      style = "warm",
      colors = {
        -- 본문 배경을 Alacritty 배경(warm 의 bg_d)과 같은 색으로 맞춘다
        bg0 = "#242628",
        -- 글자가 잘 보이도록 배경 대비를 올린다(괄호 안은 #242628 대비율)
        fg = "#d0d3d8", -- 본문 (10.1, 원래 #b1b4b9 7.3)
        light_grey = "#a5a8ad", -- 보조 글자 (6.4, 원래 #8b8d91 4.6)
        grey = "#8c8f94", -- 주석·줄 번호 (4.7, 원래 #646568 2.6)
      },
    })
    require("onedark").load()
  end,
}
