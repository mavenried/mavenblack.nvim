-- Maven Black: a Neovim colorscheme based on MavenBlack.toml.
-- Load with :colorscheme mavenblack.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") then
    vim.cmd("syntax reset")
end

vim.o.termguicolors = true
vim.g.colors_name = "mavenblack"

local p = {
    base00 = "#000000",
    base01 = "#000000",
    base02 = "#333333",
    base03 = "#666666",
    base04 = "#b8b8b8",
    base05 = "#d8d8d8",
    base06 = "#e8e8e8",
    base07 = "#f8f8f8",
    base08 = "#ab4642",
    base09 = "#dc9656",
    base0A = "#f7ca88",
    base0B = "#a1b56c",
    base0C = "#86c1b9",
    base0D = "#7cafc2",
    base0E = "#ba8baf",
    base0F = "#a16946",
}

local function hi(group, spec)
    vim.api.nvim_set_hl(0, group, spec)
end

-- Editor chrome, cursor and selection.
local editor = {
    Normal = { fg = p.base05, bg = p.base00 },
    NormalNC = { fg = p.base05, bg = p.base00 },
    NormalFloat = { fg = p.base05, bg = p.base01 },
    FloatBorder = { fg = p.base04, bg = p.base01 },
    FloatTitle = { fg = p.base0D, bg = p.base01, bold = true },
    SignColumn = { fg = p.base03, bg = p.base01 },
    FoldColumn = { fg = p.base03, bg = p.base01 },
    Folded = { fg = p.base04, bg = p.base01 },
    LineNr = { fg = p.base03, bg = p.base01 },
    CursorLine = { bg = p.base01 },
    CursorLineNr = { fg = p.base04, bg = p.base01, bold = true },
    CursorColumn = { bg = p.base01 },
    ColorColumn = { bg = p.base01 },
    Cursor = { fg = p.base04, reverse = true },
    lCursor = { fg = p.base04, reverse = true },
    TermCursor = { fg = p.base04, reverse = true },
    Visual = { bg = p.base02 },
    Search = { fg = p.base01, bg = p.base0A },
    IncSearch = { fg = p.base01, bg = p.base09 },
    CurSearch = { fg = p.base01, bg = p.base0A, bold = true },
    MatchParen = { fg = p.base0A, underline = true },
    Pmenu = { fg = p.base05, bg = p.base01 },
    PmenuSel = { fg = p.base01, bg = p.base04 },
    PmenuSbar = { bg = p.base02 },
    PmenuThumb = { bg = p.base04 },
    StatusLine = { fg = p.base04, bg = p.base01 },
    StatusLineNC = { fg = p.base03, bg = p.base01 },
    WinBar = { fg = p.base04, bg = p.base01 },
    WinBarNC = { fg = p.base03, bg = p.base01 },
    TabLine = { fg = p.base04, bg = p.base00 },
    TabLineFill = { bg = p.base00 },
    TabLineSel = { fg = p.base06, bg = p.base01 },
    VertSplit = { fg = p.base02, bg = p.base00 },
    WinSeparator = { fg = p.base02, bg = p.base00 },
    EndOfBuffer = { fg = p.base01 },
    Whitespace = { fg = p.base03 },
    NonText = { fg = p.base03 },
    SpecialKey = { fg = p.base03 },
    Conceal = { fg = p.base03 },
    QuickFixLine = { bg = p.base01 },
    Directory = { fg = p.base0D, underline = false, undercurl = false },
    Title = { fg = p.base0D, bold = true },
    Question = { fg = p.base0B },
    MoreMsg = { fg = p.base0B },
    ModeMsg = { fg = p.base0A },
    WildMenu = { fg = p.base01, bg = p.base0A },
    helpNormal = { fg = p.base06, bg = p.base01 },
}
for group, spec in pairs(editor) do
    hi(group, spec)
end

-- Core syntax groups follow the base16 semantic assignments in MavenBlack.toml.
local syntax = {
    Comment = { fg = p.base03, italic = true },
    Constant = { fg = p.base09 },
    String = { fg = p.base0B },
    Character = { fg = p.base0B },
    Number = { fg = p.base09 },
    Boolean = { fg = p.base09 },
    Float = { fg = p.base09 },
    Identifier = { fg = p.base08 },
    Function = { fg = p.base0D },
    Statement = { fg = p.base0E },
    Conditional = { fg = p.base0E },
    Repeat = { fg = p.base0E },
    Label = { fg = p.base0E },
    Operator = { fg = p.base05 },
    Keyword = { fg = p.base0E },
    Exception = { fg = p.base0E },
    PreProc = { fg = p.base0E },
    Include = { fg = p.base0E },
    Define = { fg = p.base0E },
    Macro = { fg = p.base0E },
    PreCondit = { fg = p.base0E },
    Type = { fg = p.base0A },
    StorageClass = { fg = p.base0E },
    Structure = { fg = p.base0A },
    Typedef = { fg = p.base0A },
    Special = { fg = p.base0D },
    SpecialChar = { fg = p.base0C },
    Tag = { fg = p.base08 },
    Delimiter = { fg = p.base05 },
    Error = { fg = p.base08 },
    Todo = { fg = p.base0A, bold = true },
    Underlined = { underline = false },
    Ignore = { fg = p.base03 },
}
for group, spec in pairs(syntax) do
    hi(group, spec)
end

-- Tree-sitter captures and modern LSP semantic tokens.
local treesitter = {
    ["@comment"] = "Comment",
    ["@string"] = "String",
    ["@string.escape"] = "SpecialChar",
    ["@character"] = "Character",
    ["@number"] = "Number",
    ["@boolean"] = "Boolean",
    ["@constant"] = "Constant",
    ["@constant.builtin"] = "Special",
    ["@variable"] = "Identifier",
    ["@variable.builtin"] = "Special",
    ["@variable.parameter"] = "Identifier",
    ["@property"] = "@variable.member",
    ["@variable.member"] = "String",
    ["@function"] = "Function",
    ["@function.call"] = "Function",
    ["@function.builtin"] = "Special",
    ["@method"] = "Function",
    ["@constructor"] = "Function",
    ["@keyword"] = "Keyword",
    ["@keyword.function"] = "Keyword",
    ["@keyword.operator"] = "Operator",
    ["@type"] = "Type",
    ["@type.builtin"] = "Type",
    ["@attribute"] = "Constant",
    ["@module"] = "Keyword",
    ["@namespace"] = "Keyword",
    ["@operator"] = "Operator",
    ["@punctuation"] = "Delimiter",
    ["@tag"] = "Tag",
    ["@tag.attribute"] = "Constant",
    ["@markup.heading"] = "Title",
    ["@markup.strong"] = "Bold",
    ["@markup.italic"] = "Italic",
    ["@markup.strikethrough"] = "Strikethrough",
    ["@markup.link.url"] = "Underlined",
    ["@markup.link.label"] = "Identifier",
    ["@markup.raw"] = "String",
    ["@markup.quote"] = "SpecialChar",
    ["@markup.list"] = "Identifier",
}
for capture, target in pairs(treesitter) do
    hi(capture, { link = target })
end
hi("Bold", { fg = p.base0A, bold = true })
hi("Italic", { fg = p.base0E, italic = true })
hi("Strikethrough", { strikethrough = true })

local diagnostics = {
    DiagnosticError = p.base08,
    DiagnosticWarn = p.base09,
    DiagnosticInfo = p.base0D,
    DiagnosticHint = p.base03,
    DiagnosticOk = p.base0B,
    LspDiagnosticsDefaultError = p.base08,
    LspDiagnosticsDefaultWarning = p.base09,
    LspDiagnosticsDefaultInformation = p.base0D,
    LspDiagnosticsDefaultHint = p.base03,
}
for group, color in pairs(diagnostics) do
    hi(group, { fg = color, underline = false })
end
hi("DiagnosticSignError", { fg = p.base08 })
hi("DiagnosticSignWarn", { fg = p.base09 })
hi("DiagnosticSignInfo", { fg = p.base0D })
hi("DiagnosticSignHint", { fg = p.base03 })
hi("DiagnosticVirtualTextError", { fg = p.base08, bg = p.base01 })
hi("DiagnosticVirtualTextWarn", { fg = p.base09, bg = p.base01 })
hi("DiagnosticVirtualTextInfo", { fg = p.base0D, bg = p.base01 })
hi("DiagnosticVirtualTextHint", { fg = p.base03, bg = p.base01 })
hi("DiagnosticUnderlineError", { underline = false, undercurl = false, sp = p.base08 })
hi("DiagnosticUnderlineWarn", { underline = false, undercurl = false, sp = p.base09 })
hi("DiagnosticUnderlineInfo", { underline = false, undercurl = false, sp = p.base0D })
hi("DiagnosticUnderlineHint", { underline = false, undercurl = false, sp = p.base03 })
hi("DiagnosticUnderlineOk", { underline = false, undercurl = false, sp = p.base0B })

-- File tree icons should remain clean even when a plugin links them to a
-- generic group that carries text decoration.
for _, group in ipairs({
    "NvimTreeFolderIcon",
    "NvimTreeOpenedFolderIcon",
    "NvimTreeRootFolder",
    "NvimTreeFileIcon",
    "NvimTreeSpecialFile",
    "NvimTreeImageFile",
    "NeoTreeDirectoryIcon",
    "NeoTreeFileIcon",
}) do
    hi(group, { fg = p.base0D, underline = false, undercurl = false })
end

hi("DiffAdd", { fg = p.base0B, bg = p.base01 })
hi("DiffChange", { fg = p.base09, bg = p.base01 })
hi("DiffDelete", { fg = p.base08, bg = p.base01 })
hi("DiffText", { fg = p.base0A, bg = p.base02 })
hi("Added", { fg = p.base0B })
hi("Changed", { fg = p.base09 })
hi("Removed", { fg = p.base08 })

-- Git signs and common completion/menu plugins inherit the same palette.
hi("GitSignsAdd", { fg = p.base0B })
hi("GitSignsChange", { fg = p.base09 })
hi("GitSignsDelete", { fg = p.base08 })
hi("CmpItemAbbr", { fg = p.base05 })
hi("CmpItemAbbrMatch", { fg = p.base0D, bold = true })
hi("CmpItemKindFunction", { fg = p.base0D })
hi("CmpItemKindMethod", { fg = p.base0D })
hi("CmpItemKindKeyword", { fg = p.base0E })
hi("CmpItemKindVariable", { fg = p.base08 })
hi("CmpItemKindClass", { fg = p.base0A })

vim.g.terminal_color_0 = p.base00
vim.g.terminal_color_1 = p.base08
vim.g.terminal_color_2 = p.base0B
vim.g.terminal_color_3 = p.base0A
vim.g.terminal_color_4 = p.base0D
vim.g.terminal_color_5 = p.base0E
vim.g.terminal_color_6 = p.base0C
vim.g.terminal_color_7 = p.base05
vim.g.terminal_color_8 = p.base03
vim.g.terminal_color_9 = p.base08
vim.g.terminal_color_10 = p.base0B
vim.g.terminal_color_11 = p.base0A
vim.g.terminal_color_12 = p.base0D
vim.g.terminal_color_13 = p.base0E
vim.g.terminal_color_14 = p.base0C
vim.g.terminal_color_15 = p.base07
