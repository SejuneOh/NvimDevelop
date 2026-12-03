-- 문법 색 배치를 Monokai 에 가깝게 바꾼다: 키워드 빨강, 함수 초록, 문자열 노랑,
-- 숫자·상수 보라, 타입 청록 기울임, 매개변수 주황 기울임. 색 자체는 아래 팔레트 그대로 쓴다
local function syntax_highlights()
  local keyword = { fg = "$red" }
  local func = { fg = "$green" }
  local builtin = { fg = "$cyan" }
  local param = { fg = "$orange", fmt = "italic" }
  local plain = { fg = "$fg" }
  local str = { fg = "$yellow" }
  local const = { fg = "$purple" }
  local type = { fg = "$cyan", fmt = "italic" }

  local map = {
    [keyword] = {
      "Statement",
      "Conditional",
      "Repeat",
      "Keyword",
      "Exception",
      "Include",
      "PreProc",
      "@keyword",
      "@keyword.conditional",
      "@keyword.conditional.ternary",
      "@keyword.coroutine",
      "@keyword.directive",
      "@keyword.directive.define",
      "@keyword.exception",
      "@keyword.function",
      "@keyword.import",
      "@keyword.modifier",
      "@keyword.operator",
      "@keyword.repeat",
      "@keyword.return",
      "@keyword.type",
      "@tag",
      "@tag.builtin",
      "@tag.delimiter",
      "@lsp.type.keyword",
    },
    [func] = {
      "Function",
      "@function",
      "@function.call",
      "@function.method",
      "@function.method.call",
      "@tag.attribute",
      "@lsp.type.function",
      "@lsp.type.method",
      "@lsp.typemod.function.defaultLibrary",
      "@lsp.typemod.method.defaultLibrary",
    },
    [builtin] = { "@function.builtin", "@function.macro", "@constructor", "@lsp.type.macro" },
    [param] = { "@variable.parameter", "@variable.builtin", "@lsp.type.parameter" },
    [plain] = { "@property", "@variable.member", "@module", "@lsp.type.property", "@lsp.type.namespace" },
    [str] = { "String", "@string", "@string.documentation", "@string.special.path" },
    [const] = {
      "Number",
      "Float",
      "Boolean",
      "Constant",
      "Character",
      "@number",
      "@number.float",
      "@boolean",
      "@character",
      "@string.escape",
      "@string.special.symbol",
      "@constant",
      "@constant.builtin",
      "@constant.macro",
      "@lsp.type.number",
      "@lsp.type.enumMember",
      "@lsp.typemod.variable.static",
    },
    [type] = {
      "Type",
      "@type",
      "@type.builtin",
      "@type.definition",
      "@module.builtin",
      "@lsp.type.class",
      "@lsp.type.enum",
      "@lsp.type.interface",
      "@lsp.type.struct",
      "@lsp.type.type",
      "@lsp.type.typeParameter",
      "@lsp.type.builtinType",
    },
  }

  local highlights = {
    -- 짝 괄호는 선택 영역과 같은 배경이라 구분이 안 된다. 배경 대신 굵은 밑줄로 표시한다
    MatchParen = { fg = "$yellow", bg = "NONE", fmt = "bold,underline" },
  }
  for style, groups in pairs(map) do
    for _, group in ipairs(groups) do
      highlights[group] = style
    end
  end
  return highlights
end

return {
  "navarasu/onedark.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("onedark").setup({
      style = "warm",
      colors = {
        -- 배경을 warm 보다 살짝 밝은 회색으로 올린다. 단계 사이 간격은 warm 그대로 두어
        -- 현재 줄·선택 영역·파일 트리가 본문과 구분되게 한다. Alacritty 배경은 bg0 에 맞춘다
        bg_d = "#27292b", -- 파일 트리·옆 창 (원래 #242628)
        bg0 = "#2f3033", -- 본문 (원래 #2c2d30)
        bg1 = "#383a3e", -- 현재 줄 (원래 #35373b)
        bg2 = "#414348", -- 원래 #3e4045
        bg3 = "#43454a", -- 선택 영역 (원래 #404247)
        -- 글자가 잘 보이도록 배경 대비를 올린다(괄호 안은 #2f3033 대비율)
        fg = "#d0d3d8", -- 본문 (8.8, 원래 #b1b4b9)
        light_grey = "#a5a8ad", -- 보조 글자 (5.5, 원래 #8b8d91)
        grey = "#9ea1a6", -- 주석·줄 번호 (5.1, 원래 #646568)
        red = "#e87882", -- 오류·키워드 (4.7, 원래 #e16d77 은 4.1)
        purple = "#c888dc", -- (5.0, 원래 #c27fd7 은 4.5 미만)
        -- 비교 화면 줄 배경. 원래 값은 #2c2d30 기준이라 새 배경과 거의 같은 색이 된다
        diff_add = "#3c4834", -- 추가된 줄 (원래 #32352f)
        diff_delete = "#4f3437", -- 삭제된 줄 (원래 #342f2f)
        diff_change = "#2a4258", -- 바뀐 줄 (원래 #203444)
        diff_text = "#375a77", -- 바뀐 줄 안의 바뀐 글자 (원래 #32526c)
      },
      highlights = syntax_highlights(),
    })
    require("onedark").load()
  end,
}
