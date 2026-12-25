set number
" Habilita o destaque de sintaxe
syntax enable

" Esquema de cores do vim
syntax on
set background=dark

" Send more characters for redraws
set ttyfast
" Enable mouse use in all modes
set mouse=a
" Set this to the name of your terminal that supports mouse codes.
" Must be one of: xterm, xterm2, netterm, dec, jsbterm, pterm
set ttymouse=xterm2
set cursorline
"
" TabulaÃ§Ãµes
set tabstop=4
set expandtab " Transforma tab em espaÃ§o
set shiftwidth=4
set autoindent
set smartindent
" Nome do arquivo sempre a mostra
set laststatus=2
set statusline=%F\ %l\:%c
set ruler
"
" Mouse suport
set mouse=a
"
" Ultima linha editada
autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") | exe "normal! g`\"" | endif

