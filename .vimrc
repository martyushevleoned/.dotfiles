" Плагины
source ~/.config/vim/vim-plug/plug.vim

call plug#begin()
    Plug '~/.config/vim/vim-inplace-terminal'

    Plug 'joshdick/onedark.vim'

    Plug 'ap/vim-buftabline'
        let g:buftabline_numbers = 1

    Plug 'preservim/nerdtree'
        let g:NERDTreeWinPos = 'left'
        let g:NERDTreeWinSize = 30
        let g:NERDTreeShowHidden = 1
        let g:NERDTreeMinimalUI = 1
        nnoremap <silent> <leader>e :NERDTreeToggle<CR>

    Plug 'yegappan/lsp'
        let s:bin = expand('~/.local/bin/lsp/')
        let g:lsp_servers = [
            \ #{filetype: ['c', 'cpp'], path: s:bin . 'clangd', args: ['--background-index']},
            \ #{filetype: ['sh', 'bash'], path: s:bin . 'bash-language-server', args: ['start']},
            \ #{filetype: 'python', path: s:bin . 'pylsp'},
            \ #{filetype: 'make', path: s:bin . 'make-language-server'},
            \ #{filetype: 'cmake', path: s:bin . 'neocmakelsp', args: ['stdio']},
            \ ]
call plug#end()

set termguicolors
silent! colorscheme onedark

" Vim
set encoding=utf-8
set fileencodings=ucs-bom,utf-8,latin1
set number norelativenumber
set clipboard=unnamedplus
set noswapfile
set hidden
set tabstop=4 shiftwidth=4 softtabstop=0 noexpandtab

" hotkey
tnoremap <C-]> <C-\><C-n>
