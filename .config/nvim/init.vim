call plug#begin('~/.config/nvim/plugged')

Plug 'dracula/vim', { 'as': 'dracula' }
Plug 'neoclide/coc.nvim', {'branch': 'release'}

call plug#end()

let g:coc_global_extensions = ['coc-clangd']

let g:coc_config_home = '~/.config/nvim'
inoremap <silent><expr> <TAB> pumvisible() ? "\<C-n>" : "\<TAB>"
inoremap <silent><expr> <S-TAB> pumvisible() ? "\<C-p>" : "\<S-TAB>"

inoremap <silent><expr> <CR> pumvisible() ? coc#_select_confirm() : "\<CR>"

inoremap <silent><expr> <C-Space> coc#refresh()
set termguicolors

colorscheme dracula

syntax on
filetype plugin on

hi Normal guifg=f8f8f2 guibg=NONE
hi StatusLine guifg=f8f8f2 guibg=NONE
hi VertSplit guifg=f8f8f2 guibg=NONE
hi LineNr guifg=f8f8f2 guibg=NONE


