local M = {}

function M.setup(p)
  local hl = {}

  -- Editor UI
  hl.Normal = { fg = p.fg, bg = p.bg }
  hl.NormalFloat = { fg = p.fg, bg = p.subtle }
  hl.FloatBorder = { fg = p.muted, bg = p.subtle }
  hl.FloatTitle = { fg = p.accent, bg = p.subtle, bold = true }
  hl.Cursor = { fg = p.bg, bg = p.cursor }
  hl.lCursor = { link = "Cursor" }
  hl.CursorIM = { link = "Cursor" }
  hl.CursorLine = { bg = p.subtle }
  hl.CursorColumn = { link = "CursorLine" }
  hl.ColorColumn = { bg = p.subtle }
  hl.LineNr = { fg = p.muted }
  hl.CursorLineNr = { fg = p.accent, bold = true }
  hl.SignColumn = { fg = p.muted, bg = p.bg }
  hl.VertSplit = { fg = p.subtle }
  hl.WinSeparator = { fg = p.subtle }
  hl.Folded = { fg = p.comment, bg = p.subtle }
  hl.FoldColumn = { fg = p.muted, bg = p.bg }
  hl.NonText = { fg = p.muted }
  hl.SpecialKey = { fg = p.muted }
  hl.Whitespace = { fg = p.muted }
  hl.EndOfBuffer = { fg = p.muted }

  -- Status line
  hl.StatusLine = { fg = p.fg, bg = p.subtle }
  hl.StatusLineNC = { fg = p.muted, bg = p.subtle }
  hl.WinBar = { fg = p.fg, bg = p.bg, bold = true }
  hl.WinBarNC = { fg = p.muted, bg = p.bg }
  hl.TabLine = { fg = p.muted, bg = p.subtle }
  hl.TabLineFill = { bg = p.subtle }
  hl.TabLineSel = { fg = p.fg, bg = p.bg, bold = true }

  -- Search & selection
  hl.Visual = { bg = p.selection }
  hl.VisualNOS = { link = "Visual" }
  hl.Search = { fg = p.bg, bg = p.yellow }
  hl.IncSearch = { fg = p.bg, bg = p.accent }
  hl.CurSearch = { fg = p.bg, bg = p.accent, bold = true }
  hl.Substitute = { fg = p.bg, bg = p.red }

  -- Popup menu
  hl.Pmenu = { fg = p.fg, bg = p.subtle }
  hl.PmenuSel = { fg = p.bg, bg = p.accent }
  hl.PmenuSbar = { bg = p.subtle }
  hl.PmenuThumb = { bg = p.muted }

  -- Messages
  hl.MsgArea = { fg = p.fg }
  hl.ModeMsg = { fg = p.accent, bold = true }
  hl.MoreMsg = { fg = p.info }
  hl.Question = { fg = p.info }
  hl.ErrorMsg = { fg = p.error }
  hl.WarningMsg = { fg = p.warning }

  -- Diff
  hl.DiffAdd = { fg = p.green, bg = p.subtle }
  hl.DiffChange = { fg = p.yellow, bg = p.subtle }
  hl.DiffDelete = { fg = p.red, bg = p.subtle }
  hl.DiffText = { fg = p.yellow, bg = p.selection, bold = true }

  -- Spell
  hl.SpellBad = { sp = p.error, undercurl = true }
  hl.SpellCap = { sp = p.warning, undercurl = true }
  hl.SpellLocal = { sp = p.info, undercurl = true }
  hl.SpellRare = { sp = p.hint, undercurl = true }

  -- Misc UI
  hl.Directory = { fg = p.blue }
  hl.Title = { fg = p.accent, bold = true }
  hl.Conceal = { fg = p.muted }
  hl.MatchParen = { fg = p.accent, bold = true, underline = true }
  hl.WildMenu = { fg = p.bg, bg = p.accent }

  -- Diagnostics
  hl.DiagnosticError = { fg = p.error }
  hl.DiagnosticWarn = { fg = p.warning }
  hl.DiagnosticInfo = { fg = p.info }
  hl.DiagnosticHint = { fg = p.hint }
  hl.DiagnosticOk = { fg = p.ok }
  hl.DiagnosticUnderlineError = { sp = p.error, undercurl = true }
  hl.DiagnosticUnderlineWarn = { sp = p.warning, undercurl = true }
  hl.DiagnosticUnderlineInfo = { sp = p.info, undercurl = true }
  hl.DiagnosticUnderlineHint = { sp = p.hint, undercurl = true }
  hl.DiagnosticUnderlineOk = { sp = p.ok, undercurl = true }
  hl.DiagnosticVirtualTextError = { fg = p.error, italic = true }
  hl.DiagnosticVirtualTextWarn = { fg = p.warning, italic = true }
  hl.DiagnosticVirtualTextInfo = { fg = p.info, italic = true }
  hl.DiagnosticVirtualTextHint = { fg = p.hint, italic = true }
  hl.DiagnosticSignError = { fg = p.error }
  hl.DiagnosticSignWarn = { fg = p.warning }
  hl.DiagnosticSignInfo = { fg = p.info }
  hl.DiagnosticSignHint = { fg = p.hint }

  -- Syntax (standard Vim groups)
  hl.Comment = { fg = p.comment, italic = true }
  hl.Constant = { fg = p.magenta }
  hl.String = { fg = p.green }
  hl.Character = { fg = p.green }
  hl.Number = { fg = p.magenta }
  hl.Boolean = { fg = p.magenta }
  hl.Float = { fg = p.magenta }
  hl.Identifier = { fg = p.fg }
  hl.Function = { fg = p.yellow }
  hl.Statement = { fg = p.red }
  hl.Conditional = { fg = p.red }
  hl.Repeat = { fg = p.red }
  hl.Label = { fg = p.red }
  hl.Operator = { fg = p.cyan }
  hl.Keyword = { fg = p.red }
  hl.Exception = { fg = p.red }
  hl.PreProc = { fg = p.blue }
  hl.Include = { fg = p.blue }
  hl.Define = { fg = p.blue }
  hl.Macro = { fg = p.blue }
  hl.PreCondit = { fg = p.blue }
  hl.Type = { fg = p.yellow }
  hl.StorageClass = { fg = p.red }
  hl.Structure = { fg = p.yellow }
  hl.Typedef = { fg = p.yellow }
  hl.Special = { fg = p.accent }
  hl.SpecialChar = { fg = p.accent }
  hl.Tag = { fg = p.blue }
  hl.Delimiter = { fg = p.fg }
  hl.SpecialComment = { fg = p.comment, bold = true }
  hl.Debug = { fg = p.red }
  hl.Underlined = { underline = true }
  hl.Ignore = { fg = p.muted }
  hl.Error = { fg = p.error, bold = true }
  hl.Todo = { fg = p.accent, bold = true }
  hl.Added = { fg = p.green }
  hl.Changed = { fg = p.yellow }
  hl.Removed = { fg = p.red }

  -- Treesitter
  hl["@variable"] = { fg = p.fg }
  hl["@variable.builtin"] = { fg = p.magenta, italic = true }
  hl["@variable.parameter"] = { fg = p.fg, italic = true }
  hl["@variable.member"] = { fg = p.fg }
  hl["@constant"] = { fg = p.magenta }
  hl["@constant.builtin"] = { fg = p.magenta, bold = true }
  hl["@constant.macro"] = { fg = p.magenta }
  hl["@module"] = { fg = p.blue }
  hl["@label"] = { fg = p.red }
  hl["@string"] = { fg = p.green }
  hl["@string.escape"] = { fg = p.accent }
  hl["@string.regexp"] = { fg = p.accent }
  hl["@string.special"] = { fg = p.accent }
  hl["@string.special.symbol"] = { fg = p.magenta }
  hl["@string.special.url"] = { fg = p.blue, underline = true }
  hl["@character"] = { fg = p.green }
  hl["@character.special"] = { fg = p.accent }
  hl["@boolean"] = { fg = p.magenta }
  hl["@number"] = { fg = p.magenta }
  hl["@number.float"] = { fg = p.magenta }
  hl["@type"] = { fg = p.yellow }
  hl["@type.builtin"] = { fg = p.yellow, italic = true }
  hl["@type.definition"] = { fg = p.yellow }
  hl["@attribute"] = { fg = p.blue }
  hl["@property"] = { fg = p.fg }
  hl["@function"] = { fg = p.yellow }
  hl["@function.builtin"] = { fg = p.yellow, italic = true }
  hl["@function.call"] = { fg = p.yellow }
  hl["@function.macro"] = { fg = p.blue }
  hl["@function.method"] = { fg = p.yellow }
  hl["@function.method.call"] = { fg = p.yellow }
  hl["@constructor"] = { fg = p.yellow }
  hl["@operator"] = { fg = p.cyan }
  hl["@keyword"] = { fg = p.red }
  hl["@keyword.coroutine"] = { fg = p.red, italic = true }
  hl["@keyword.function"] = { fg = p.red }
  hl["@keyword.operator"] = { fg = p.red }
  hl["@keyword.import"] = { fg = p.blue }
  hl["@keyword.storage"] = { fg = p.red }
  hl["@keyword.repeat"] = { fg = p.red }
  hl["@keyword.return"] = { fg = p.red }
  hl["@keyword.exception"] = { fg = p.red }
  hl["@keyword.conditional"] = { fg = p.red }
  hl["@keyword.directive"] = { fg = p.blue }
  hl["@punctuation.delimiter"] = { fg = p.fg }
  hl["@punctuation.bracket"] = { fg = p.fg }
  hl["@punctuation.special"] = { fg = p.accent }
  hl["@comment"] = { fg = p.comment, italic = true }
  hl["@comment.documentation"] = { fg = p.comment }
  hl["@comment.error"] = { fg = p.error, bold = true }
  hl["@comment.warning"] = { fg = p.warning, bold = true }
  hl["@comment.todo"] = { fg = p.accent, bold = true }
  hl["@comment.note"] = { fg = p.info, bold = true }
  hl["@markup.strong"] = { bold = true }
  hl["@markup.italic"] = { italic = true }
  hl["@markup.strikethrough"] = { strikethrough = true }
  hl["@markup.underline"] = { underline = true }
  hl["@markup.heading"] = { fg = p.accent, bold = true }
  hl["@markup.raw"] = { fg = p.green }
  hl["@markup.link"] = { fg = p.blue, underline = true }
  hl["@markup.link.url"] = { fg = p.blue, underline = true }
  hl["@markup.link.label"] = { fg = p.blue }
  hl["@markup.list"] = { fg = p.red }
  hl["@markup.math"] = { fg = p.magenta }
  hl["@tag"] = { fg = p.red }
  hl["@tag.attribute"] = { fg = p.yellow }
  hl["@tag.delimiter"] = { fg = p.fg }
  hl["@diff.plus"] = { fg = p.green }
  hl["@diff.minus"] = { fg = p.red }
  hl["@diff.delta"] = { fg = p.yellow }

  -- LSP semantic tokens
  hl["@lsp.type.class"] = { fg = p.yellow }
  hl["@lsp.type.decorator"] = { fg = p.blue }
  hl["@lsp.type.enum"] = { fg = p.yellow }
  hl["@lsp.type.enumMember"] = { fg = p.magenta }
  hl["@lsp.type.function"] = { fg = p.yellow }
  hl["@lsp.type.interface"] = { fg = p.yellow }
  hl["@lsp.type.macro"] = { fg = p.blue }
  hl["@lsp.type.method"] = { fg = p.yellow }
  hl["@lsp.type.namespace"] = { fg = p.blue }
  hl["@lsp.type.parameter"] = { fg = p.fg, italic = true }
  hl["@lsp.type.property"] = { fg = p.fg }
  hl["@lsp.type.struct"] = { fg = p.yellow }
  hl["@lsp.type.type"] = { fg = p.yellow }
  hl["@lsp.type.typeParameter"] = { fg = p.yellow, italic = true }
  hl["@lsp.type.variable"] = { fg = p.fg }

  -- Git signs
  hl.GitSignsAdd = { fg = p.green }
  hl.GitSignsChange = { fg = p.yellow }
  hl.GitSignsDelete = { fg = p.red }

  -- Telescope
  hl.TelescopeBorder = { fg = p.muted }
  hl.TelescopeTitle = { fg = p.accent, bold = true }
  hl.TelescopePromptPrefix = { fg = p.accent }
  hl.TelescopeSelection = { bg = p.selection }
  hl.TelescopeMatching = { fg = p.accent, bold = true }
  hl.TelescopeNormal = { fg = p.fg, bg = p.bg }

  -- nvim-cmp
  hl.CmpItemAbbr = { fg = p.fg }
  hl.CmpItemAbbrMatch = { fg = p.accent, bold = true }
  hl.CmpItemAbbrMatchFuzzy = { fg = p.accent, bold = true }
  hl.CmpItemAbbrDeprecated = { fg = p.muted, strikethrough = true }
  hl.CmpItemKind = { fg = p.blue }
  hl.CmpItemMenu = { fg = p.muted }

  -- Indent blankline
  hl.IblIndent = { fg = p.subtle }
  hl.IblScope = { fg = p.muted }

  -- Lazy
  hl.LazyButton = { fg = p.fg, bg = p.subtle }
  hl.LazyButtonActive = { fg = p.bg, bg = p.accent, bold = true }
  hl.LazyH1 = { fg = p.bg, bg = p.accent, bold = true }

  -- Mason
  hl.MasonHeader = { fg = p.bg, bg = p.accent, bold = true }
  hl.MasonHighlight = { fg = p.blue }
  hl.MasonHighlightBlock = { fg = p.bg, bg = p.blue }

  return hl
end

return M
