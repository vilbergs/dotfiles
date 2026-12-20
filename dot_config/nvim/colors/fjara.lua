-- Fjara, the HQ design system, for Neovim. Dark only: the black-sand shore.
-- Tokens: https://claude.ai/artifact/KZYYFQjw6NofPCStwNq8jv
--
-- Ink on paper; context in muted, meta in faint; hairlines in `line`, never boxes.
-- Colour only for meaning: eldur for errors and removals, mosi for additions and
-- success, jokull for focus (search, selection, changes). The one solid block is
-- what is chosen: the completion row, the current search hit, the mode in the
-- statusline. Syntax stays near-monochrome, with strings in glacier water and
-- constants in a dry ochre so the eye has two quiet anchors.

vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then vim.cmd.syntax("reset") end
vim.o.termguicolors = true
vim.g.colors_name = "fjara"

local c = {
  paper   = "#131516", -- basalt-950
  paper2  = "#1e2122", -- basalt-900
  line    = "#393d3e", -- basalt-800
  strong  = "#7f8382", -- basalt-500, line-strong
  faint   = "#a0a4a4", -- basalt-400
  muted   = "#bec1c1", -- basalt-300
  ink     = "#e8e9e7", -- basalt-100
  surf    = "#f4f4f2", -- basalt-50
  pale    = "#d5d7d5", -- basalt-200
  eldur   = "#e58067", mosi = "#91a887", jokull = "#78a8ba",
  ochre   = "#c9aa6c", -- the Fjara Obsidian theme's yellow
  lupina  = "#9c93e8", -- lupina-400, the accent: illustration and brand, never state
  -- tinted grounds: the meaning colours at their 900 step
  eldur_g = "#440a00", mosi_g = "#172810", jokull_g = "#022733",
  select  = "#29353a", -- jokull at 22% over black sand
  visual  = "#064455", -- jokull-800: a selection you cannot miss
  search  = "#3d3116", -- a dark ochre ground, so a search hit is not a selection
  kw      = "#a1c4d2", -- jokull-300, keywords
  str     = "#b2c4ab", -- mosi-300, strings
  ty      = "#9c93e8", -- lupina-400, types
  fn      = "#dfb867", -- signal yellow, functions
  cst     = "#f5a794", -- eldur-300, constants and numbers
  sred, sgreen, syellow, sblue = "#f37e61", "#81b668", "#dfb867", "#5fb1ce",
}

local function hi(group, spec) vim.api.nvim_set_hl(0, group, spec) end
local function link(group, to) vim.api.nvim_set_hl(0, group, { link = to }) end

-- Ground and text
hi("Normal",        { fg = c.ink, bg = c.paper })
hi("NormalFloat",   { fg = c.ink, bg = c.paper2 })
hi("FloatBorder",   { fg = c.line, bg = c.paper2 })
hi("FloatTitle",    { fg = c.faint, bg = c.paper2 })
hi("NormalNC",      { fg = c.ink, bg = c.paper })
hi("Comment",       { fg = c.faint })
hi("NonText",       { fg = c.line })
hi("Whitespace",    { fg = c.line })
hi("SpecialKey",    { fg = c.line })
hi("EndOfBuffer",   { fg = c.paper })
hi("Conceal",       { fg = c.faint })
hi("Directory",     { fg = c.ink })
hi("Title",         { fg = c.ink })
hi("Question",      { fg = c.muted })
hi("MoreMsg",       { fg = c.muted })
hi("ModeMsg",       { fg = c.muted })
hi("WarningMsg",    { fg = c.syellow })
hi("ErrorMsg",      { fg = c.sred })

-- Gutter, cursor, lines
hi("LineNr",        { fg = c.strong })
hi("LineNrAbove",   { fg = c.strong })
hi("LineNrBelow",   { fg = c.strong })
hi("CursorLineNr",  { fg = c.ink })
hi("CursorLine",    { bg = c.paper2 })
hi("CursorColumn",  { bg = c.paper2 })
hi("ColorColumn",   { bg = c.paper2 })
hi("SignColumn",    { fg = c.faint, bg = c.paper })
hi("FoldColumn",    { fg = c.faint, bg = c.paper })
hi("Folded",        { fg = c.faint, bg = c.paper2 })
hi("Cursor",        { fg = c.paper, bg = c.ink })
hi("lCursor",       { fg = c.paper, bg = c.ink })
hi("TermCursor",    { fg = c.paper, bg = c.ink })
hi("WinSeparator",  { fg = c.line, bg = c.paper })
hi("VertSplit",     { fg = c.line, bg = c.paper })

-- Chosen things fill with ink; focus is glacier water
hi("Visual",        { bg = c.visual })
hi("VisualNOS",     { bg = c.visual })
hi("Search",        { fg = c.ink, bg = c.search })
hi("CurSearch",     { fg = c.paper, bg = c.ink })
hi("IncSearch",     { fg = c.paper, bg = c.ink })
hi("Substitute",    { fg = c.paper, bg = c.ink })
hi("MatchParen",    { fg = c.ink, bg = c.line })
hi("QuickFixLine",  { bg = c.paper2 })

-- Statusline, tabs, menus
hi("StatusLine",    { fg = c.muted, bg = c.paper2 })
hi("StatusLineNC",  { fg = c.faint, bg = c.paper2 })
hi("TabLine",       { fg = c.faint, bg = c.paper })
hi("TabLineFill",   { bg = c.paper })
hi("TabLineSel",    { fg = c.paper, bg = c.ink })
hi("WinBar",        { fg = c.muted, bg = c.paper })
hi("WinBarNC",      { fg = c.faint, bg = c.paper })
hi("Pmenu",         { fg = c.ink, bg = c.paper2 })
hi("PmenuSel",      { fg = c.paper, bg = c.ink })
hi("PmenuKind",     { fg = c.faint, bg = c.paper2 })
hi("PmenuKindSel",  { fg = c.paper, bg = c.ink })
hi("PmenuExtra",    { fg = c.faint, bg = c.paper2 })
hi("PmenuExtraSel", { fg = c.paper, bg = c.ink })
hi("PmenuSbar",     { bg = c.paper2 })
hi("PmenuThumb",    { bg = c.line })
hi("WildMenu",      { fg = c.paper, bg = c.ink })

-- Diff: meaning colours on their own tinted grounds
hi("DiffAdd",       { bg = c.mosi_g })
hi("DiffDelete",    { fg = c.line, bg = c.eldur_g })
hi("DiffChange",    { bg = c.jokull_g })
hi("DiffText",      { fg = c.ink, bg = "#064455" })
hi("Added",         { fg = c.mosi })
hi("Removed",       { fg = c.eldur })
hi("Changed",       { fg = c.jokull })
hi("diffAdded",     { fg = c.mosi })
hi("diffRemoved",   { fg = c.eldur })
hi("diffChanged",   { fg = c.jokull })
hi("diffLine",      { fg = c.faint })
hi("diffFile",      { fg = c.muted })

-- Spelling
hi("SpellBad",      { sp = c.eldur, undercurl = true })
hi("SpellCap",      { sp = c.ochre, undercurl = true })
hi("SpellLocal",    { sp = c.jokull, undercurl = true })
hi("SpellRare",     { sp = c.faint, undercurl = true })

-- Syntax: five quiet hues so the shape of code reads at a glance:
-- keywords jokull-300, strings mosi-300, functions yellow, types lupina, constants eldur-300,
-- comments faint. Diagnostics, git signs and tree icons use the signal colours: in a list,
-- colour is how you parse it.
hi("Identifier",    { fg = c.ink })
hi("Function",      { fg = c.fn })
hi("Statement",     { fg = c.kw })
hi("Keyword",       { fg = c.kw })
hi("Conditional",   { fg = c.kw })
hi("Repeat",        { fg = c.kw })
hi("Label",         { fg = c.kw })
hi("Exception",     { fg = c.kw })
hi("Operator",      { fg = c.muted })
hi("Delimiter",     { fg = c.muted })
hi("PreProc",       { fg = c.muted })
hi("Include",       { fg = c.muted })
hi("Define",        { fg = c.muted })
hi("Macro",         { fg = c.muted })
hi("Type",          { fg = c.ty })
hi("StorageClass",  { fg = c.ty })
hi("Structure",     { fg = c.ty })
hi("Typedef",       { fg = c.ty })
hi("Constant",      { fg = c.cst })
hi("Number",        { fg = c.cst })
hi("Float",         { fg = c.cst })
hi("Boolean",       { fg = c.cst })
hi("String",        { fg = c.str })
hi("Character",     { fg = c.str })
hi("Special",       { fg = c.muted })
hi("SpecialChar",   { fg = c.muted })
hi("SpecialComment",{ fg = c.faint })
hi("Tag",           { fg = c.kw })
hi("Debug",         { fg = c.faint })
hi("Underlined",    { fg = c.ink, underline = true })
hi("Ignore",        { fg = c.line })
hi("Error",         { fg = c.eldur })
hi("Todo",          { fg = c.paper, bg = c.ink })

-- Treesitter
link("@variable", "Identifier")
hi("@variable.builtin",   { fg = c.pale })
hi("@variable.parameter", { fg = c.ink })
hi("@variable.member",    { fg = c.ink })
link("@constant", "Constant")
link("@constant.builtin", "Constant")
link("@module", "Type")
link("@string", "String")
link("@string.escape", "SpecialChar")
link("@string.special.url", "Underlined")
link("@character", "Character")
link("@number", "Number")
link("@boolean", "Boolean")
link("@float", "Float")
link("@function", "Function")
link("@function.builtin", "Function")
link("@function.call", "Function")
link("@function.method", "Function")
link("@constructor", "Type")
link("@operator", "Operator")
link("@keyword", "Keyword")
link("@keyword.function", "Keyword")
link("@keyword.return", "Keyword")
link("@keyword.import", "Include")
link("@punctuation", "Delimiter")
link("@punctuation.bracket", "Delimiter")
link("@punctuation.delimiter", "Delimiter")
link("@punctuation.special", "Special")
link("@comment", "Comment")
hi("@comment.todo",    { fg = c.paper, bg = c.ink })
hi("@comment.note",    { fg = c.paper, bg = c.jokull })
hi("@comment.warning", { fg = c.paper, bg = c.ochre })
hi("@comment.error",   { fg = c.paper, bg = c.eldur })
link("@type", "Type")
link("@type.builtin", "Type")
link("@property", "@variable.member")
link("@attribute", "PreProc")
link("@tag", "Tag")
hi("@tag.attribute", { fg = c.str })
hi("@tag.delimiter", { fg = c.muted })
hi("@markup.heading", { fg = c.ink })
hi("@markup.strong",  { fg = c.ink, bold = true })
hi("@markup.italic",  { fg = c.ink, italic = true })
hi("@markup.link",    { fg = c.ink, underline = true })
hi("@markup.link.url",{ fg = c.muted, underline = true })
hi("@markup.raw",     { fg = c.muted, bg = c.paper2 })
hi("@markup.list",    { fg = c.muted })
hi("@markup.quote",   { fg = c.muted })
hi("@diff.plus",  { fg = c.mosi })
hi("@diff.minus", { fg = c.eldur })
hi("@diff.delta", { fg = c.jokull })

-- LSP and diagnostics
hi("DiagnosticError", { fg = c.sred })
hi("DiagnosticWarn",  { fg = c.syellow })
hi("DiagnosticInfo",  { fg = c.sblue })
hi("DiagnosticHint",  { fg = c.faint })
hi("DiagnosticOk",    { fg = c.sgreen })
hi("DiagnosticUnderlineError", { sp = c.eldur, undercurl = true })
hi("DiagnosticUnderlineWarn",  { sp = c.ochre, undercurl = true })
hi("DiagnosticUnderlineInfo",  { sp = c.jokull, undercurl = true })
hi("DiagnosticUnderlineHint",  { sp = c.faint, undercurl = true })
hi("DiagnosticVirtualTextError", { fg = c.sred, bg = c.paper2 })
hi("DiagnosticVirtualTextWarn",  { fg = c.syellow, bg = c.paper2 })
hi("DiagnosticVirtualTextInfo",  { fg = c.sblue, bg = c.paper2 })
hi("DiagnosticVirtualTextHint",  { fg = c.faint, bg = c.paper2 })
hi("LspReferenceText",  { bg = c.paper2 })
hi("LspReferenceRead",  { bg = c.paper2 })
hi("LspReferenceWrite", { bg = c.line })
hi("LspInlayHint",      { fg = c.strong, bg = c.paper })
hi("LspCodeLens",       { fg = c.strong })

-- Plugins
hi("GitSignsAdd",    { fg = c.sgreen })
hi("GitSignsChange", { fg = c.syellow })
hi("GitSignsDelete", { fg = c.sred })
hi("TelescopeBorder",        { fg = c.line, bg = c.paper })
hi("TelescopeNormal",        { fg = c.ink, bg = c.paper })
hi("TelescopeTitle",         { fg = c.faint })
hi("TelescopePromptPrefix",  { fg = c.ink })
hi("TelescopeSelection",     { fg = c.ink, bg = c.paper2 })
hi("TelescopeSelectionCaret",{ fg = c.ink, bg = c.paper2 })
hi("TelescopeMatching",      { fg = c.surf, underline = true })
hi("TelescopeMultiSelection",{ fg = c.ink, bg = c.select })
hi("NvimTreeNormal",         { fg = c.muted, bg = c.paper })
hi("NvimTreeNormalNC",       { fg = c.muted, bg = c.paper })
hi("NvimTreeWinSeparator",   { fg = c.line, bg = c.paper })
hi("NvimTreeRootFolder",     { fg = c.faint })
hi("NvimTreeFolderName",     { fg = c.ink })
hi("NvimTreeOpenedFolderName", { fg = c.ink })
hi("NvimTreeEmptyFolderName",{ fg = c.muted })
hi("NvimTreeFolderIcon",     { fg = c.sblue })
hi("NvimTreeFileIcon",       { fg = c.muted })
hi("NvimTreeIndentMarker",   { fg = c.line })
hi("NvimTreeCursorLine",     { bg = c.paper2 })
hi("NvimTreeGitDirty",       { fg = c.syellow })
hi("NvimTreeGitNew",         { fg = c.sgreen })
hi("NvimTreeGitDeleted",     { fg = c.sred })
hi("NvimTreeGitStaged",      { fg = c.sgreen })
hi("NvimTreeSpecialFile",    { fg = c.ink })
hi("NvimTreeSymlink",        { fg = c.sblue })
hi("NvimTreeExecFile",       { fg = c.sgreen })
hi("IblIndent",              { fg = c.paper2 })
hi("IblScope",               { fg = c.line })
hi("IblWhitespace",          { fg = c.paper2 })
hi("WhichKey",               { fg = c.ink })
hi("WhichKeyGroup",          { fg = c.muted })
hi("WhichKeyDesc",           { fg = c.muted })
hi("WhichKeySeparator",      { fg = c.faint })
hi("WhichKeyNormal",         { fg = c.ink, bg = c.paper2 })
hi("WhichKeyBorder",         { fg = c.line, bg = c.paper2 })
hi("LazyNormal",             { fg = c.ink, bg = c.paper2 })
hi("LazyButton",             { fg = c.muted, bg = c.paper2 })
hi("LazyButtonActive",       { fg = c.paper, bg = c.ink })
hi("LazyH1",                 { fg = c.paper, bg = c.ink })
hi("LazySpecial",            { fg = c.jokull })
hi("LazyProgressDone",       { fg = c.ink })
hi("LazyProgressTodo",       { fg = c.line })

-- Terminal
vim.g.terminal_color_0  = c.line
vim.g.terminal_color_1  = "#f37e61" -- signal red
vim.g.terminal_color_2  = "#81b668" -- signal green
vim.g.terminal_color_3  = "#dfb867" -- signal yellow
vim.g.terminal_color_4  = "#5fb1ce" -- signal blue
vim.g.terminal_color_5  = "#9c93e8" -- lupina-400
vim.g.terminal_color_6  = "#79aca0"
vim.g.terminal_color_7  = c.muted
vim.g.terminal_color_8  = c.faint
vim.g.terminal_color_9  = "#f5a794"
vim.g.terminal_color_10 = "#b2c4ab"
vim.g.terminal_color_11 = "#e3c385"
vim.g.terminal_color_12 = "#a1c4d2"
vim.g.terminal_color_13 = "#bab5f6" -- lupina-300
vim.g.terminal_color_14 = "#92c5b9"
vim.g.terminal_color_15 = c.ink
