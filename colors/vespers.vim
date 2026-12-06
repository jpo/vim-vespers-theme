" Vespers colorscheme for Vim & Neovim
" Based on omarchy-vespers-theme (https://github.com/jpo/omarchy-vespers-theme)
" License: MIT

if has('nvim')
  lua require('vespers').load()
  finish
endif

" ---------------------------------------------------------------------------
" Standalone Vim 8 / 9 implementation
" ---------------------------------------------------------------------------

if exists('g:colors_name')
  hi clear
endif

if exists('syntax_on')
  syntax reset
endif

set background=dark
let g:colors_name = 'vespers'

" User options (matching Neovim config defaults)
let s:transparent     = get(g:, 'vespers_transparent', 0)
let s:dim_inactive    = get(g:, 'vespers_dim_inactive', 0)
let s:italic_comments = get(g:, 'vespers_italic_comments', 1)
let s:italic_keywords = get(g:, 'vespers_italic_keywords', 0)
let s:terminal_colors = get(g:, 'vespers_terminal_colors', 1)

" Palette: [gui_hex, cterm_256]
" Strictly faithful to omarchy-vespers-theme/colors.toml
let s:p = {
      \ 'none':                ['NONE',    'NONE'],
      \ 'accent':              ['#C8A36D', '179'],
      \ 'selection':           ['#50412E', '238'],
      \ 'muted':               ['#968D7B', '246'],
      \ 'bg':                  ['#1B1B17', '234'],
      \ 'bg_dark':             ['#151512', '233'],
      \ 'bg_darker':           ['#10110F', '233'],
      \ 'bg_light':            ['#2A2820', '235'],
      \ 'fg':                  ['#E8DEC7', '187'],
      \ 'fg_dark':             ['#968D7B', '246'],
      \ 'fg_light':            ['#BFB39A', '144'],
      \ 'fg_bright':           ['#FFF2D8', '230'],
      \ 'red':                 ['#DD8877', '174'],
      \ 'yellow':              ['#C8A36D', '179'],
      \ 'orange':              ['#D7976D', '173'],
      \ 'green':               ['#A9B185', '108'],
      \ 'cyan':                ['#97B7AE', '109'],
      \ 'blue':                ['#94ADBA', '110'],
      \ 'magenta':             ['#BCA1B1', '139'],
      \ 'brown':               ['#876A4E', '95'],
      \ 'bright_red':          ['#F1A28F', '210'],
      \ 'bright_yellow':       ['#E8C68A', '222'],
      \ 'bright_green':        ['#C4CC9D', '150'],
      \ 'bright_cyan':         ['#B3D1C7', '152'],
      \ 'bright_blue':         ['#B2C9D4', '152'],
      \ 'bright_magenta':      ['#D9BCCC', '182'],
      \ 'cursor':              ['#E8DEC7', '187'],
      \ 'selection_fg':        ['#FFF2D8', '230'],
      \ 'bg_search':           ['#4B412F', '238'],
      \ 'border':              ['#564635', '239'],
      \ 'gutter':              ['#5F5A4E', '241'],
      \ 'indent_guide':        ['#36342D', '236'],
      \ 'indent_guide_active': ['#7A6646', '243'],
      \ 'bg_fold':             ['#26241D', '235'],
      \ 'diff_add':            ['#323329', '22'],
      \ 'diff_delete':         ['#3A2C26', '52'],
      \ 'diff_change':         ['#2C2F2E', '236'],
      \ 'diff_text':           ['#4B412F', '58'],
      \ }

let s:bg            = s:transparent ? s:p.none : s:p.bg
let s:bg_nc         = s:transparent ? s:p.none : (s:dim_inactive ? s:p.bg_dark : s:p.bg)
let s:bg_statusline = s:transparent ? s:p.none : s:p.bg_dark
let s:bg_statusnc   = s:transparent ? s:p.none : s:p.bg_darker
let s:comment_style = s:italic_comments ? 'italic' : 'NONE'
let s:keyword_style = s:italic_keywords ? 'italic' : 'NONE'

function! s:hi(group, fg, bg, ...) abort
  let l:attr = a:0 >= 1 ? a:1 : 'NONE'
  let l:sp   = a:0 >= 2 ? a:2 : s:p.none
  let l:cmd  = 'highlight ' . a:group
        \ . ' guifg=' . a:fg[0] . ' ctermfg=' . a:fg[1]
        \ . ' guibg=' . a:bg[0] . ' ctermbg=' . a:bg[1]
        \ . ' gui='   . l:attr  . ' cterm='   . (l:attr ==# 'undercurl' ? 'underline' : l:attr)
  if l:sp[0] !=# 'NONE'
    let l:cmd .= ' guisp=' . l:sp[0]
  endif
  execute l:cmd
endfunction

" ---------------------------------------------------------------------------
" Editor UI
" ---------------------------------------------------------------------------
call s:hi('Normal',         s:p.fg,           s:bg)
call s:hi('NormalNC',       s:dim_inactive ? s:p.fg_light : s:p.fg, s:bg_nc)
call s:hi('ColorColumn',    s:p.none,         s:p.bg_light)
call s:hi('Conceal',        s:p.muted,        s:p.none)
call s:hi('Cursor',         s:p.bg,           s:p.cursor)
call s:hi('lCursor',        s:p.bg,           s:p.cursor)
call s:hi('CursorIM',       s:p.bg,           s:p.cursor)
call s:hi('CursorColumn',   s:p.none,         s:p.bg_light)
call s:hi('CursorLine',     s:p.none,         s:p.bg_light)
call s:hi('CursorLineNr',   s:p.accent,       s:p.bg_light, 'bold')
call s:hi('CursorLineFold', s:p.accent,       s:p.bg_light)
call s:hi('CursorLineSign', s:p.none,         s:p.bg_light)

call s:hi('Directory',      s:p.blue,         s:p.none)
call s:hi('DiffAdd',        s:p.none,         s:p.diff_add)
call s:hi('DiffChange',     s:p.none,         s:p.diff_change)
call s:hi('DiffDelete',     s:p.red,          s:p.diff_delete)
call s:hi('DiffText',       s:p.fg_bright,    s:p.diff_text, 'bold')
call s:hi('EndOfBuffer',    s:p.bg_light,     s:p.none)
call s:hi('ErrorMsg',       s:p.red,          s:p.none, 'bold')
call s:hi('VertSplit',      s:p.border,       s:p.none)
call s:hi('Folded',         s:p.fg_light,     s:p.bg_fold)
call s:hi('FoldColumn',     s:p.gutter,       s:bg)
call s:hi('SignColumn',     s:p.gutter,       s:bg)
call s:hi('Substitute',     s:p.bg,           s:p.orange, 'bold')

call s:hi('LineNr',         s:p.gutter,       s:p.none)
call s:hi('LineNrAbove',    s:p.gutter,       s:p.none)
call s:hi('LineNrBelow',    s:p.gutter,       s:p.none)
call s:hi('MatchParen',     s:p.bright_yellow, s:p.selection, 'bold')
call s:hi('ModeMsg',        s:p.fg_light,     s:p.none, 'bold')
call s:hi('MoreMsg',        s:p.cyan,         s:p.none, 'bold')
call s:hi('NonText',        s:p.indent_guide_active, s:p.none)

call s:hi('Pmenu',          s:p.fg,           s:p.bg_dark)
call s:hi('PmenuSel',       s:p.selection_fg, s:p.selection, 'bold')
call s:hi('PmenuSbar',      s:p.none,         s:p.bg_dark)
call s:hi('PmenuThumb',     s:p.none,         s:p.brown)
call s:hi('PmenuKind',      s:p.accent,       s:p.bg_dark)
call s:hi('PmenuKindSel',   s:p.bright_yellow, s:p.selection, 'bold')
call s:hi('PmenuExtra',     s:p.muted,        s:p.bg_dark)
call s:hi('PmenuExtraSel',  s:p.fg_light,     s:p.selection)
call s:hi('PmenuMatch',     s:p.bright_yellow, s:p.bg_dark, 'bold')
call s:hi('PmenuMatchSel',  s:p.bright_yellow, s:p.selection, 'bold')

call s:hi('Question',       s:p.cyan,         s:p.none)
call s:hi('QuickFixLine',   s:p.none,         s:p.selection, 'bold')
call s:hi('Search',         s:p.fg_bright,    s:p.bg_search)
call s:hi('IncSearch',      s:p.bg_darker,    s:p.accent, 'bold')
call s:hi('CurSearch',      s:p.bg_darker,    s:p.bright_yellow, 'bold')
call s:hi('SpecialKey',     s:p.muted,        s:p.none)

call s:hi('SpellBad',       s:p.none,         s:p.none, 'undercurl', s:p.red)
call s:hi('SpellCap',       s:p.none,         s:p.none, 'undercurl', s:p.yellow)
call s:hi('SpellLocal',     s:p.none,         s:p.none, 'undercurl', s:p.blue)
call s:hi('SpellRare',      s:p.none,         s:p.none, 'undercurl', s:p.cyan)

call s:hi('StatusLine',     s:p.fg,           s:bg_statusline)
call s:hi('StatusLineNC',   s:p.muted,        s:bg_statusnc)
call s:hi('StatusLineTerm', s:p.fg,           s:bg_statusline)
call s:hi('StatusLineTermNC', s:p.muted,      s:bg_statusnc)
call s:hi('TabLine',        s:p.muted,        s:p.bg_darker)
call s:hi('TabLineFill',    s:p.none,         s:p.bg_darker)
call s:hi('TabLineSel',     s:p.fg_bright,    s:p.bg_light, 'bold')

call s:hi('Title',          s:p.accent,       s:p.none, 'bold')
call s:hi('Visual',         s:p.none,         s:p.selection)
call s:hi('VisualNOS',      s:p.none,         s:p.selection)
call s:hi('WarningMsg',     s:p.yellow,       s:p.none, 'bold')
call s:hi('WildMenu',       s:p.selection_fg, s:p.selection, 'bold')
call s:hi('Terminal',       s:p.fg,           s:bg)

" ---------------------------------------------------------------------------
" Standard Syntax
" ---------------------------------------------------------------------------
call s:hi('Comment',        s:p.muted,        s:p.none, s:comment_style)

call s:hi('Constant',       s:p.orange,       s:p.none)
call s:hi('String',         s:p.green,        s:p.none)
call s:hi('Character',      s:p.bright_green, s:p.none)
call s:hi('Number',         s:p.orange,       s:p.none)
call s:hi('Boolean',        s:p.orange,       s:p.none)
call s:hi('Float',          s:p.orange,       s:p.none)

call s:hi('Identifier',     s:p.fg,           s:p.none)
call s:hi('Function',       s:p.blue,         s:p.none)

call s:hi('Statement',      s:p.magenta,      s:p.none, s:keyword_style)
call s:hi('Conditional',    s:p.magenta,      s:p.none, s:keyword_style)
call s:hi('Repeat',         s:p.magenta,      s:p.none, s:keyword_style)
call s:hi('Label',          s:p.accent,       s:p.none)
call s:hi('Operator',       s:p.fg_light,     s:p.none)
call s:hi('Keyword',        s:p.magenta,      s:p.none, s:keyword_style)
call s:hi('Exception',      s:p.red,          s:p.none, s:keyword_style)

call s:hi('PreProc',        s:p.cyan,         s:p.none)
call s:hi('Include',        s:p.magenta,      s:p.none)
call s:hi('Define',         s:p.magenta,      s:p.none)
call s:hi('Macro',          s:p.bright_blue,  s:p.none)
call s:hi('PreCondit',      s:p.magenta,      s:p.none)

call s:hi('Type',           s:p.yellow,       s:p.none)
call s:hi('StorageClass',   s:p.magenta,      s:p.none, s:keyword_style)
call s:hi('Structure',      s:p.yellow,       s:p.none)
call s:hi('Typedef',        s:p.yellow,       s:p.none)

call s:hi('Special',        s:p.bright_yellow, s:p.none)
call s:hi('SpecialChar',    s:p.bright_yellow, s:p.none)
call s:hi('Tag',            s:p.red,          s:p.none)
call s:hi('Delimiter',      s:p.fg_light,     s:p.none)
call s:hi('SpecialComment', s:p.fg_light,     s:p.none, 'italic')
call s:hi('Debug',          s:p.orange,       s:p.none)

call s:hi('Underlined',     s:p.none,         s:p.none, 'underline')
call s:hi('Ignore',         s:p.muted,        s:p.none)
call s:hi('Error',          s:p.red,          s:p.none)
call s:hi('Todo',           s:p.bg_darker,    s:p.accent, 'bold')

" Diff & Git
call s:hi('diffAdded',         s:p.green,     s:p.none)
call s:hi('diffRemoved',       s:p.red,       s:p.none)
call s:hi('diffChanged',       s:p.blue,      s:p.none)
call s:hi('diffOldFile',       s:p.red,       s:p.none)
call s:hi('diffNewFile',       s:p.green,     s:p.none)
call s:hi('diffFile',          s:p.blue,      s:p.none, 'bold')
call s:hi('diffLine',          s:p.cyan,      s:p.none)
call s:hi('diffIndexLine',     s:p.magenta,   s:p.none)
call s:hi('gitcommitSummary',  s:p.fg_bright, s:p.none)
call s:hi('gitcommitOverflow', s:p.red,       s:p.none)

" Markdown & HTML
call s:hi('htmlH1',                   s:p.accent,        s:p.none, 'bold')
call s:hi('htmlH2',                   s:p.bright_yellow, s:p.none, 'bold')
call s:hi('htmlH3',                   s:p.blue,          s:p.none, 'bold')
call s:hi('htmlH4',                   s:p.cyan,          s:p.none, 'bold')
call s:hi('htmlH5',                   s:p.magenta,       s:p.none, 'bold')
call s:hi('htmlH6',                   s:p.green,         s:p.none, 'bold')
call s:hi('markdownH1',               s:p.accent,        s:p.none, 'bold')
call s:hi('markdownH2',               s:p.bright_yellow, s:p.none, 'bold')
call s:hi('markdownH3',               s:p.blue,          s:p.none, 'bold')
call s:hi('markdownH4',               s:p.cyan,          s:p.none, 'bold')
call s:hi('markdownH5',               s:p.magenta,       s:p.none, 'bold')
call s:hi('markdownH6',               s:p.green,         s:p.none, 'bold')
call s:hi('markdownHeadingDelimiter', s:p.brown,         s:p.none, 'bold')
call s:hi('markdownCode',             s:p.green,         s:p.none)
call s:hi('markdownCodeBlock',        s:p.green,         s:p.none)
call s:hi('markdownLinkText',         s:p.blue,          s:p.none)
call s:hi('markdownUrl',              s:p.cyan,          s:p.none, 'underline')
call s:hi('markdownBlockquote',       s:p.muted,         s:p.none, 'italic')

" ---------------------------------------------------------------------------
" Classic Vim Plugins (GitGutter, Signify, ALE, CoC, NERDTree)
" ---------------------------------------------------------------------------
call s:hi('GitGutterAdd',             s:p.green,   s:bg)
call s:hi('GitGutterChange',          s:p.blue,    s:bg)
call s:hi('GitGutterDelete',          s:p.red,     s:bg)
call s:hi('GitGutterChangeDelete',    s:p.orange,  s:bg)
call s:hi('SignifySignAdd',           s:p.green,   s:bg)
call s:hi('SignifySignChange',        s:p.blue,    s:bg)
call s:hi('SignifySignDelete',        s:p.red,     s:bg)

call s:hi('ALEErrorSign',             s:p.red,     s:bg)
call s:hi('ALEWarningSign',           s:p.yellow,  s:bg)
call s:hi('ALEInfoSign',              s:p.blue,    s:bg)
call s:hi('ALEError',                 s:p.none,    s:p.none, 'undercurl', s:p.red)
call s:hi('ALEWarning',               s:p.none,    s:p.none, 'undercurl', s:p.yellow)
call s:hi('ALEInfo',                  s:p.none,    s:p.none, 'undercurl', s:p.blue)

call s:hi('CocErrorSign',             s:p.red,     s:bg)
call s:hi('CocWarningSign',           s:p.yellow,  s:bg)
call s:hi('CocInfoSign',              s:p.blue,    s:bg)
call s:hi('CocHintSign',              s:p.cyan,    s:bg)
call s:hi('CocErrorHighlight',        s:p.none,    s:p.none, 'undercurl', s:p.red)
call s:hi('CocWarningHighlight',      s:p.none,    s:p.none, 'undercurl', s:p.yellow)
call s:hi('CocInfoHighlight',         s:p.none,    s:p.none, 'undercurl', s:p.blue)
call s:hi('CocHintHighlight',         s:p.none,    s:p.none, 'undercurl', s:p.cyan)
call s:hi('CocFloating',              s:p.fg,      s:p.bg_dark)

call s:hi('NERDTreeDir',              s:p.blue,    s:p.none)
call s:hi('NERDTreeDirSlash',         s:p.muted,   s:p.none)
call s:hi('NERDTreeOpenable',         s:p.accent,  s:p.none)
call s:hi('NERDTreeClosable',         s:p.accent,  s:p.none)
call s:hi('NERDTreeFile',             s:p.fg,      s:p.none)
call s:hi('NERDTreeExecFile',         s:p.green,   s:p.none)
call s:hi('NERDTreeCWD',              s:p.accent,  s:p.none, 'bold')

" ---------------------------------------------------------------------------
" Terminal ANSI Colors (Vim 8 / 9)
" ---------------------------------------------------------------------------
if s:terminal_colors
  let g:terminal_ansi_colors = [
        \ s:p.bg[0],
        \ s:p.red[0],
        \ s:p.green[0],
        \ s:p.yellow[0],
        \ s:p.blue[0],
        \ s:p.magenta[0],
        \ s:p.cyan[0],
        \ s:p.fg[0],
        \ s:p.muted[0],
        \ s:p.bright_red[0],
        \ s:p.bright_green[0],
        \ s:p.bright_yellow[0],
        \ s:p.bright_blue[0],
        \ s:p.bright_magenta[0],
        \ s:p.bright_cyan[0],
        \ s:p.fg_bright[0],
        \ ]
endif

delfunction s:hi
unlet s:p s:bg s:bg_nc s:bg_statusline s:bg_statusnc s:comment_style s:keyword_style
unlet s:transparent s:dim_inactive s:italic_comments s:italic_keywords s:terminal_colors
