" Faded Dusk - Vim colorscheme
" Matches the foot / waybar / mango / rofi palette.

hi clear
if exists("syntax_on")
  syntax reset
endif
let g:colors_name = "faded-dusk"
set background=dark

" --- Palette ---
let s:bg       = "#15100F"
let s:surface  = "#2B2223"
let s:border   = "#4A3B3C"
let s:rose     = "#A98A83"
let s:clay     = "#8C7062"
let s:tan      = "#C4A77D"
let s:text     = "#EAD7B0"
let s:red      = "#C98B7A"
let s:brred    = "#9C6B62"
let s:green    = "#7F8464"
let s:brgreen  = "#9EA07C"
let s:blue     = "#6F7F8A"
let s:brblue   = "#8FA0A8"
let s:cyan     = "#7D8A85"
let s:brcyan   = "#9AAA9F"
let s:comment  = "#8C7062"
let s:none     = "NONE"

function! s:hi(group, fg, bg, attr)
  let l:cmd = "hi " . a:group
  let l:cmd .= " guifg=" . a:fg
  let l:cmd .= " guibg=" . a:bg
  let l:cmd .= " gui=" . (a:attr == "" ? "NONE" : a:attr)
  let l:cmd .= " ctermfg=NONE ctermbg=NONE cterm=" . (a:attr == "" ? "NONE" : a:attr)
  execute l:cmd
endfunction

" --- UI ---
call s:hi("Normal",       s:text,  s:bg,      "")
call s:hi("NormalFloat",  s:text,  s:surface, "")
call s:hi("NonText",      s:border, s:none,   "")
call s:hi("EndOfBuffer",  s:bg,    s:none,    "")
call s:hi("Cursor",       s:bg,    s:tan,     "")
call s:hi("CursorLine",   s:none,  s:surface, "")
call s:hi("CursorLineNr", s:tan,   s:surface, "bold")
call s:hi("LineNr",       s:clay,  s:none,    "")
call s:hi("SignColumn",   s:clay,  s:bg,      "")
call s:hi("ColorColumn",  s:none,  s:surface, "")
call s:hi("VertSplit",    s:border, s:bg,     "")
call s:hi("WinSeparator", s:border, s:bg,     "")
call s:hi("StatusLine",   s:text,  s:surface, "")
call s:hi("StatusLineNC", s:clay,  s:bg,      "")
call s:hi("TabLine",      s:clay,  s:bg,      "")
call s:hi("TabLineFill",  s:none,  s:bg,      "")
call s:hi("TabLineSel",   s:tan,   s:surface, "bold")
call s:hi("Visual",       s:none,  s:border,  "")
call s:hi("VisualNOS",    s:none,  s:border,  "")
call s:hi("Search",       s:bg,    s:tan,     "")
call s:hi("IncSearch",    s:bg,    s:red,     "")
call s:hi("CurSearch",    s:bg,    s:red,     "")
call s:hi("MatchParen",   s:tan,   s:border,  "bold")
call s:hi("Pmenu",        s:text,  s:surface, "")
call s:hi("PmenuSel",     s:tan,   s:border,  "")
call s:hi("PmenuSbar",    s:none,  s:surface, "")
call s:hi("PmenuThumb",   s:none,  s:clay,    "")
call s:hi("WildMenu",     s:tan,   s:border,  "")
call s:hi("Folded",       s:rose,  s:surface, "")
call s:hi("FoldColumn",   s:clay,  s:bg,      "")
call s:hi("Directory",    s:tan,   s:none,    "")
call s:hi("Title",        s:tan,   s:none,    "bold")
call s:hi("ErrorMsg",     s:red,   s:none,    "bold")
call s:hi("WarningMsg",   s:tan,   s:none,    "")
call s:hi("ModeMsg",      s:tan,   s:none,    "bold")
call s:hi("MoreMsg",      s:green, s:none,    "")
call s:hi("Question",     s:tan,   s:none,    "")
call s:hi("Conceal",      s:clay,  s:none,    "")
call s:hi("SpecialKey",   s:clay,  s:none,    "")
call s:hi("Whitespace",   s:border, s:none,   "")
call s:hi("SpellBad",     s:red,   s:none,    "undercurl")
call s:hi("SpellCap",     s:blue,  s:none,    "undercurl")
call s:hi("SpellLocal",   s:cyan,  s:none,    "undercurl")
call s:hi("SpellRare",    s:brgreen, s:none,  "undercurl")

" --- Syntax ---
call s:hi("Comment",      s:comment, s:none,  "italic")
call s:hi("Constant",     s:brred,   s:none,  "")
call s:hi("String",       s:green,   s:none,  "")
call s:hi("Character",    s:green,   s:none,  "")
call s:hi("Number",       s:brred,   s:none,  "")
call s:hi("Boolean",      s:brred,   s:none,  "")
call s:hi("Float",        s:brred,   s:none,  "")
call s:hi("Identifier",   s:rose,    s:none,  "")
call s:hi("Function",     s:tan,     s:none,  "")
call s:hi("Statement",    s:rose,    s:none,  "bold")
call s:hi("Conditional",  s:rose,    s:none,  "bold")
call s:hi("Repeat",       s:rose,    s:none,  "bold")
call s:hi("Label",        s:rose,    s:none,  "")
call s:hi("Operator",     s:text,    s:none,  "")
call s:hi("Keyword",      s:rose,    s:none,  "bold")
call s:hi("Exception",    s:red,     s:none,  "bold")
call s:hi("PreProc",      s:brblue,  s:none,  "")
call s:hi("Include",      s:brblue,  s:none,  "")
call s:hi("Define",       s:brblue,  s:none,  "")
call s:hi("Macro",        s:brblue,  s:none,  "")
call s:hi("PreCondit",    s:brblue,  s:none,  "")
call s:hi("Type",         s:brcyan,  s:none,  "")
call s:hi("StorageClass", s:brcyan,  s:none,  "")
call s:hi("Structure",    s:brcyan,  s:none,  "")
call s:hi("Typedef",      s:brcyan,  s:none,  "")
call s:hi("Special",      s:tan,     s:none,  "")
call s:hi("SpecialChar",  s:tan,     s:none,  "")
call s:hi("Tag",          s:tan,     s:none,  "")
call s:hi("Delimiter",    s:clay,    s:none,  "")
call s:hi("Debug",        s:red,     s:none,  "")
call s:hi("Underlined",   s:blue,    s:none,  "underline")
call s:hi("Ignore",       s:border,  s:none,  "")
call s:hi("Error",        s:red,     s:bg,    "bold")
call s:hi("Todo",         s:bg,      s:tan,   "bold")

" --- Diff / Git ---
call s:hi("DiffAdd",      s:green,   s:surface, "")
call s:hi("DiffChange",   s:tan,     s:surface, "")
call s:hi("DiffDelete",   s:red,     s:surface, "")
call s:hi("DiffText",     s:bg,      s:tan,     "")
call s:hi("diffAdded",    s:green,   s:none,    "")
call s:hi("diffRemoved",  s:red,     s:none,    "")
call s:hi("gitcommitComment", s:comment, s:none, "italic")

" --- Diagnostics (built-in LSP) ---
call s:hi("DiagnosticError", s:red,   s:none, "")
call s:hi("DiagnosticWarn",  s:tan,   s:none, "")
call s:hi("DiagnosticInfo",  s:blue,  s:none, "")
call s:hi("DiagnosticHint",  s:cyan,  s:none, "")
call s:hi("DiagnosticOk",    s:green, s:none, "")

" --- Terminal colors (for :terminal) ---
let g:terminal_ansi_colors = [
      \ "#2B2223", s:brred, s:green, s:tan,
      \ s:blue, s:rose, s:cyan, s:text,
      \ s:border, s:red, s:brgreen, "#E4CC9A",
      \ s:brblue, "#C2A09B", s:brcyan, "#F5E9D2"]
