set termguicolors 
set background=dark 
syntax on 
set tabstop=4 
set shiftwidth=4 
set softtabstop=4 
set autoindent 
set smartindent 
set number 
set relativenumber 
set cursorline 
set laststatus=2 
set noshowmode

packadd termdebug


nnoremap <Leader>cc :set colorcolumn=80<cr>

let g:modes = {'n':'NORMAL','i':'INSERT','v':'VISUAL','V':'V-LINE',"\<C-v>":'V-BLOCK','c':'COMMAND','R':'REPLACE','t':'TERMINAL'}

function! StatusMode()
  let m = mode()
  let grp = m ==# 'i' ? 'ModeInsert'
        \ : m =~# "^[vV\<C-v>]" ? 'ModeVisual'
        \ : m ==# 'R' ? 'ModeReplace'
        \ : m ==# 't' ? 'ModeTerm'
        \ : 'ModeNormal'
  return '%#' . grp . '# ' . get(g:modes, m, m) . ' %*'
endfunction

function! GitBranch()
  let l:dir = expand('%:p:h')
  if empty(l:dir) | return '' | endif
  let l:branch = trim(system('git -C ' . shellescape(l:dir) . ' branch --show-current 2>/dev/null'))
  return v:shell_error || empty(l:branch) ? '' : ' ' . l:branch . ' '
endfunction

augroup gitbranch
  autocmd!
  autocmd BufEnter,BufWritePost,FocusGained,ShellCmdPost * let b:git_branch = GitBranch()
augroup END

set statusline=%{%StatusMode()%}%#StatusBranch#%{get(b:,'git_branch','')}%*\ %f\ %m%=%l:%c\

function! MyColors()
  highlight Normal       guifg=#ABB2BF guibg=NONE ctermbg=NONE
  highlight CursorLine   guibg=#2C313A cterm=NONE gui=NONE
  highlight LineNr       ctermfg=darkgrey guifg=#5C6370
  highlight CursorLineNr guifg=#E5C07B gui=bold cterm=bold
  highlight EndOfBuffer  ctermfg=darkgrey guifg=#5C6370
  highlight Statement    ctermfg=170 guifg=#C678DD
  highlight Type         ctermfg=114 guifg=#50FA7B
  highlight PreProc      guifg=#E06C75
  highlight Comment      guifg=#5C6370 gui=italic
  highlight String       guifg=#50FA7B
  highlight Constant     guifg=#D19A66
  highlight Function     guifg=#61AFEF
  highlight StatusLine   guifg=#ABB2BF guibg=#3E4452 gui=NONE cterm=NONE
  highlight StatusLineNC guifg=#5C6370 guibg=#2C313A gui=NONE cterm=NONE
  highlight StatusBranch guifg=#50FA7B guibg=#4B5263 gui=bold cterm=bold
  highlight ModeNormal   guifg=#282C34 guibg=#C678DD gui=bold
  highlight ModeInsert   guifg=#282C34 guibg=#61AFEF gui=bold
  highlight ModeVisual   guifg=#282C34 guibg=#E5C07B gui=bold
  highlight ModeReplace  guifg=#282C34 guibg=#E06C75 gui=bold
  highlight ModeTerm     guifg=#282C34 guibg=#61AFEF gui=bold
endfunction

augroup mycolors
  autocmd!
  autocmd ColorScheme * call MyColors()
augroup END
call MyColors()

augroup cfunctions
  autocmd!
  autocmd Syntax c,cpp syntax match cFunction "\<\h\w*\ze\s*("
  autocmd Syntax c,cpp highlight link cFunction Function
augroup END

