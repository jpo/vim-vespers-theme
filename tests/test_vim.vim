" Headless Vim verification test suite for vespers

let s:errors = []

function! s:assert_eq(actual, expected, msg) abort
  if a:actual !=# a:expected
    call add(s:errors, printf('%s: expected %s, got %s', a:msg, string(a:expected), string(a:actual)))
  endif
endfunction

function! s:hl_attr(group, attr, mode) abort
  let l:id = synIDtrans(hlID(a:group))
  return synIDattr(l:id, a:attr, a:mode)
endfunction

set termguicolors
colorscheme vespers

" 1. Basic metadata
call s:assert_eq(g:colors_name, 'vespers', 'g:colors_name')
call s:assert_eq(&background, 'dark', 'background')

" 2. Core UI & syntax highlight groups (GUI + cterm)
call s:assert_eq(toupper(s:hl_attr('Normal', 'fg', 'gui')), '#E8DEC7', 'Normal guifg')
call s:assert_eq(toupper(s:hl_attr('Normal', 'bg', 'gui')), '#1B1B17', 'Normal guibg')
call s:assert_eq(s:hl_attr('Normal', 'fg', 'cterm'), '187', 'Normal ctermfg')
call s:assert_eq(s:hl_attr('Normal', 'bg', 'cterm'), '234', 'Normal ctermbg')

call s:assert_eq(toupper(s:hl_attr('Comment', 'fg', 'gui')), '#968D7B', 'Comment guifg')
call s:assert_eq(s:hl_attr('Comment', 'italic', 'gui'), '1', 'Comment italic default')
call s:assert_eq(toupper(s:hl_attr('String', 'fg', 'gui')), '#A9B185', 'String guifg')
call s:assert_eq(toupper(s:hl_attr('Function', 'fg', 'gui')), '#94ADBA', 'Function guifg')
call s:assert_eq(toupper(s:hl_attr('Keyword', 'fg', 'gui')), '#BCA1B1', 'Keyword guifg')
call s:assert_eq(s:hl_attr('Keyword', 'italic', 'gui'), '', 'Keyword italic default')
call s:assert_eq(toupper(s:hl_attr('Type', 'fg', 'gui')), '#C8A36D', 'Type guifg')
call s:assert_eq(toupper(s:hl_attr('Visual', 'bg', 'gui')), '#50412E', 'Visual guibg')
call s:assert_eq(toupper(s:hl_attr('CursorLine', 'bg', 'gui')), '#2A2820', 'CursorLine guibg')
call s:assert_eq(toupper(s:hl_attr('PmenuSel', 'bg', 'gui')), '#50412E', 'PmenuSel guibg')
call s:assert_eq(toupper(s:hl_attr('DiffAdd', 'bg', 'gui')), '#323329', 'DiffAdd guibg')
call s:assert_eq(toupper(s:hl_attr('Todo', 'bg', 'gui')), '#C8A36D', 'Todo guibg')

" 3. Terminal ANSI colors
call s:assert_eq(len(g:terminal_ansi_colors), 16, 'terminal_ansi_colors length')
call s:assert_eq(g:terminal_ansi_colors[0], '#1B1B17', 'ansi[0]')
call s:assert_eq(g:terminal_ansi_colors[1], '#DD8877', 'ansi[1]')
call s:assert_eq(g:terminal_ansi_colors[3], '#C8A36D', 'ansi[3]')
call s:assert_eq(g:terminal_ansi_colors[7], '#E8DEC7', 'ansi[7]')
call s:assert_eq(g:terminal_ansi_colors[15], '#FFF2D8', 'ansi[15]')

" 4. User option globals
let g:vespers_transparent = 1
let g:vespers_italic_comments = 0
let g:vespers_italic_keywords = 1
colorscheme vespers
call s:assert_eq(s:hl_attr('Normal', 'bg', 'gui'), '', 'Normal guibg transparent')
call s:assert_eq(s:hl_attr('Comment', 'italic', 'gui'), '', 'Comment italic disabled')
call s:assert_eq(s:hl_attr('Keyword', 'italic', 'gui'), '1', 'Keyword italic enabled')

let g:vespers_transparent = 0
let g:vespers_dim_inactive = 1
colorscheme vespers
call s:assert_eq(toupper(s:hl_attr('NormalNC', 'bg', 'gui')), '#151512', 'NormalNC guibg dim_inactive')

" 5. Lightline colorscheme autoload
runtime autoload/lightline/colorscheme/vespers.vim
call s:assert_eq(exists('g:lightline#colorscheme#vespers#palette'), 1, 'lightline palette exists')
for s:mode in ['normal', 'insert', 'visual', 'replace', 'command', 'terminal', 'inactive', 'tabline']
  call s:assert_eq(has_key(g:lightline#colorscheme#vespers#palette, s:mode), 1, 'lightline mode ' . s:mode)
endfor
call s:assert_eq(g:lightline#colorscheme#vespers#palette.normal.left[0][1], '#C8A36D', 'lightline normal accent bg')

if !empty(s:errors)
  for s:err in s:errors
    verbose echom 'FAIL: ' . s:err
  endfor
  cquit!
endif

verbose echom 'ALL VIM TESTS PASSED'
qall!
