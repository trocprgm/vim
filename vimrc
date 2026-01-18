set nocompatible

"runtime! plugin/sensible.vim runtime! archlinux.vim

set laststatus=1

" ln -s /home/username/.vim /root/.vim
" ln -s /home/username/.vimrc /root/.vimrc
" create symbolic link in /root/ so sudo vim functions like regular vim
" if you use /etc/vimrc then sensible will shit the bed

"/usr/share/vim/vimefiles/archlinux.vim
"regular defaults

"~/.vim/plugged/vim-sensible/plugin/sensible.vim
"defaults added by sensible


call plug#begin()
Plug 'ptzz/lf.vim'
Plug 'voldikss/vim-floaterm'
Plug 'tpope/vim-sensible'
Plug 'tpope/vim-surround'
Plug 'junegunn/fzf.vim'
Plug 'junegunn/fzf'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'chrisbra/Colorizer'
Plug 'vimwiki/vimwiki'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'chrisbra/Recover.vim'
Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'nvim-lua/kickstart.nvim'
call plug#end()

let vimwiki_list = [
  \ {'path': '~/MEGA/vimwiki/',
  \ 'syntax': 'default',
  \  'ext': '.wiki',
  \ 'diary_frequency': 'weekly'}]


  "\ 'template_path': '~/MEGA/vimwiki/templates',
    "\ 'path_html': '~/MEGA/vimwiki/public_html',
  "\ 'template_default': 'default',
  "\ 'template_default': 'def_template',
  "\ 'template_ext': '.html'}]

"let g:vimwiki_valid_html_tags = 'b,i,s,u,sub,sup,kbd,br,hr, pre, script'

"vvvv for gvim and vim
function! LF()
    let temp = tempname()
    exec 'silent !lf -selection-path=' . shellescape(temp)
    if !filereadable(temp)
        redraw!
        return
    endif
    let names = readfile(temp)
    if empty(names)
        redraw!
        return
    endif
    exec 'edit ' . fnameescape(names[0])
    for name in names[1:]
        exec 'argadd ' . fnameescape(name)
    endfor
    redraw!
endfunction
command! -bar LF call LF()




filetype plugin indent on

" let g:vimwiki_diary_frequency = 'weekly'

let skip_defaults_vim=1
set clipboard=unnamedplus
filetype on

" Find files using Telescope command-line sugar.
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>

let @o ='o€ý5xxxk'
"let @O ='O€ý5j'
let @e ='oprintf("\x1B[€ý5'

"let g:floaterm_keymap_new = '<Leader>fn'

"let g:floaterm_keymap_new    = '<F7>'
"let g:floaterm_keymap_prev   = '<F8>'
"let g:floaterm_keymap_next   = '<F9>'
let g:floaterm_keymap_toggle = '<F12>'
"let g:floaterm_keymap_new
"let g:floaterm_keymap_prev
"let g:floaterm_keymap_next
"let g:floaterm_keymap_first
"let g:floaterm_keymap_last
"let g:floaterm_keymap_hide
"let g:floaterm_keymap_show
"let g:floaterm_keymap_kill
"let g:floaterm_keymap_toggle

set runtimepath+=/home/rhom/.local/share/nvim/plugged/mason.nvim/
set runtimepath+=/home/rhom/.local/share/nvim/mason/
set runtimepath+=/home/rhom/.local/share/nvim/plugged/mason-lspconfig.nvim/

set backup                 " enable backup files
set writebackup            " keep a backup while writing
set backupdir=~/.local/share/nvim/backup
set backupext=.bak         " use .bak extension
colo slate

set laststatus=1
set undofile
" set undodir=~/.vim/undodir " Or your preferred directory for undo files
set undodir=~/.local/share/nvim/undo
"autocmd FileType * setlocal formatoptions-=o
"set errorformat^=%-G%f:%l:\ warning:%m
 map <C-l> gt
 map <C-h> gT
 map <C-t> :tabnew<CR>
 "map <C-w> :tabclose<CR>
"nnoremap <C-S-I> :tabprevious<CR>
"nnoremap <C-I> :tabnext<CR>
"Maps next and previos tab
 map <C-j> <C-d> 
 map <C-k> <C-u>
"map <PageDown> <C-d>
"map <PageUp> <C-u>
"Maps page up and page down to a kinda scroll


nnoremap ? :nohlsearch<CR>
"? clears the search field
inoremap <C-_> <C-p>
" Ctrl-/ behaves like Ctrl-P
inoremap <C-p> <Esc>
" Ctrl-P behaves like Escape
nnoremap <C-_> <C-p>
" Make Ctrl-/ act like Ctrl-P (previous command)
"nnoremap <C-p> <Nop>
" makes ctrl-p do nothing in command mode

set relativenumber
set number
set showmode
set shiftwidth=4
set tabstop=4
set expandtab
set showmatch
set hlsearch
set cursorline
set ignorecase
set cursorcolumn
set wrap
set scrolloff=10
set wildignore=*.docx,*.jpg,*.png,*.gif,*.pdf,*.pyc,*.exe,*.flv,*.img,*.xlsx
set title
set titlestring=%F

"function! ClangCheckImpl(cmd)
"  if &autowrite | wall | endif
"  echo "Running " . a:cmd . " ..."
"  let l:output = system(a:cmd)
"  cexpr l:output
"  cwindow
"  let w:quickfix_title = a:cmd
"  if v:shell_error != 0
"    cc
"  endif
"  let g:clang_check_last_cmd = a:cmd
"endfunction
"
"function! ClangCheck()
"  let l:filename = expand('%')
"  if l:filename =~ '\.\(cpp\|cxx\|cc\|c\)$'
"    call ClangCheckImpl("clang-check " . l:filename)
"  elseif exists("g:clang_check_last_cmd")
"    call ClangCheckImpl(g:clang_check_last_cmd)
"  else
"    echo "Can't detect file's compilation arguments and no previous clang-check invocation!"
"  endif
"endfunction
""
"nmap <silent> <F5> :call ClangCheck()<CR><CR>
"
