" Vespers colorscheme for lightline.vim
" Palette strictly faithful to omarchy-vespers-theme/colors.toml

let s:bg_dark   = ['#151512', '233']
let s:bg_darker = ['#10110F', '233']
let s:bg_light  = ['#2A2820', '235']
let s:fg        = ['#E8DEC7', '187']
let s:fg_light  = ['#BFB39A', '144']
let s:fg_bright = ['#FFF2D8', '230']
let s:muted     = ['#968D7B', '246']
let s:accent    = ['#C8A36D', '179']
let s:green     = ['#A9B185', '108']
let s:magenta   = ['#BCA1B1', '139']
let s:red       = ['#DD8877', '174']
let s:orange    = ['#D7976D', '173']
let s:cyan      = ['#97B7AE', '109']
let s:yellow    = ['#C8A36D', '179']

function! s:pair(fg, bg, ...) abort
  if a:0 >= 1
    return [a:fg[0], a:bg[0], a:fg[1], a:bg[1], a:1]
  endif
  return [a:fg[0], a:bg[0], a:fg[1], a:bg[1]]
endfunction

let s:p = {
      \ 'normal':   {},
      \ 'insert':   {},
      \ 'replace':  {},
      \ 'visual':   {},
      \ 'command':  {},
      \ 'terminal': {},
      \ 'inactive': {},
      \ 'tabline':  {},
      \ }

let s:p.normal.left     = [s:pair(s:bg_darker, s:accent, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.normal.middle   = [s:pair(s:fg_light, s:bg_dark)]
let s:p.normal.right    = [s:pair(s:bg_darker, s:accent, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.normal.error    = [s:pair(s:bg_darker, s:red, 'bold')]
let s:p.normal.warning  = [s:pair(s:bg_darker, s:yellow, 'bold')]

let s:p.insert.left     = [s:pair(s:bg_darker, s:green, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.insert.middle   = s:p.normal.middle
let s:p.insert.right    = [s:pair(s:bg_darker, s:green, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.visual.left     = [s:pair(s:bg_darker, s:magenta, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.visual.middle   = s:p.normal.middle
let s:p.visual.right    = [s:pair(s:bg_darker, s:magenta, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.replace.left    = [s:pair(s:bg_darker, s:red, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.replace.middle  = s:p.normal.middle
let s:p.replace.right   = [s:pair(s:bg_darker, s:red, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.command.left    = [s:pair(s:bg_darker, s:orange, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.command.middle  = s:p.normal.middle
let s:p.command.right   = [s:pair(s:bg_darker, s:orange, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.terminal.left   = [s:pair(s:bg_darker, s:cyan, 'bold'), s:pair(s:fg, s:bg_light)]
let s:p.terminal.middle = s:p.normal.middle
let s:p.terminal.right  = [s:pair(s:bg_darker, s:cyan, 'bold'), s:pair(s:fg, s:bg_light)]

let s:p.inactive.left   = [s:pair(s:muted, s:bg_darker), s:pair(s:muted, s:bg_darker)]
let s:p.inactive.middle = [s:pair(s:muted, s:bg_darker)]
let s:p.inactive.right  = [s:pair(s:muted, s:bg_darker), s:pair(s:muted, s:bg_darker)]

let s:p.tabline.left    = [s:pair(s:muted, s:bg_darker)]
let s:p.tabline.tabsel  = [s:pair(s:fg_bright, s:bg_light, 'bold')]
let s:p.tabline.middle  = [s:pair(s:muted, s:bg_darker)]
let s:p.tabline.right   = [s:pair(s:bg_darker, s:accent, 'bold')]

let g:lightline#colorscheme#vespers#palette = s:p

delfunction s:pair
unlet s:p s:bg_dark s:bg_darker s:bg_light s:fg s:fg_light s:fg_bright s:muted
unlet s:accent s:green s:magenta s:red s:orange s:cyan s:yellow
