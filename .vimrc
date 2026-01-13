" --- vim-plug ---
let s:plug_dir = expand('~/.vim/vim-plug')
if !filereadable(s:plug_dir . '/plug.vim')
    let s:result = system('git clone --depth=1 https://github.com/junegunn/vim-plug.git ' . shellescape(s:plug_dir))
    if v:shell_error
        echomsg 'vim-plug: ' . s:result
    endif
endif

if filereadable(s:plug_dir . '/plug.vim')
    execute 'source ' . fnameescape(s:plug_dir . '/plug.vim')
    call plug#begin('~/.vim/plugged')

    " Строка состояния и панель буферов
    Plug 'vim-airline/vim-airline'
        let g:airline_theme = 'onedark'
        let g:airline_powerline_fonts = 1
        let g:airline#extensions#tabline#enabled = 1
        let g:airline#extensions#tabline#buffer_nr_show = 1

    " Дерево файлов проекта
    Plug 'preservim/nerdtree'
        let g:NERDTreeShowHidden = 1
        let g:NERDTreeMinimalUI = 1
        let g:NERDTreeDirArrowExpandable = ''
        let g:NERDTreeDirArrowCollapsible = ''
        nnoremap <silent> <leader>e :NERDTreeToggle<CR>

    " Установка утилиты нечёткого поиска fzf
    Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }

    " Поиск файлов и текста через fzf в Vim
    Plug 'junegunn/fzf.vim'
        if executable('rg')
            let $FZF_DEFAULT_COMMAND = 'rg --files --hidden -g !.git'
            let s:grep = 'rg --hidden -g !.git --column --line-number --no-heading --color=always --smart-case -- '
        else
            let $FZF_DEFAULT_COMMAND = 'find . -name .git -prune -o -type f -print'
            let s:grep = 'grep -rnIH --exclude-dir=.git -- '
        endif
        command! LiveGrep call fzf#vim#grep2(s:grep, '', fzf#vim#with_preview())
        nnoremap <silent> <leader>f :Files<CR>
        nnoremap <silent> <leader>g :LiveGrep<CR>

    " Быстрый переход к словам по меткам
    Plug 'easymotion/vim-easymotion'
        let g:EasyMotion_do_mapping = 0
        nmap <leader>h <Plug>(easymotion-overwin-w)
        xmap <leader>h <Plug>(easymotion-bd-w)

    " Команды Git и просмотр diff
    Plug 'tpope/vim-fugitive'
        function! s:OpenDiff() abort
            let parent = FugitiveExecute(['rev-parse', '--verify', 'HEAD~1'])
            execute 'tab Git --paginate diff ' . (parent.exit_status ? 'HEAD' : 'HEAD~1')
            nnoremap <buffer> <silent> <leader>dc :tabclose<CR>
        endfunction
        nnoremap <silent> <leader>do :call <SID>OpenDiff()<CR>

    " Отметки добавленных, изменённых и удалённых строк на полях
    Plug 'airblade/vim-gitgutter'
        set updatetime=250

    " LSP: автодополнение, диагностика и семантическая подсветка
    Plug 'yegappan/lsp'
        let s:servers = [
            \ #{filetype: ['c', 'cpp'], path: 'clangd', args: ['--background-index']},
            \ #{filetype: ['sh', 'bash'], path: 'bash-language-server', args: ['start']},
            \ #{filetype: ['python'], path: 'pylsp'},
            \ #{filetype: ['make'], path: 'autotools-language-server'},
            \ #{filetype: ['cmake'], path: 'neocmakelsp', args: ['stdio']},
            \ ]
        for s:server in s:servers
            if !executable(s:server.path)
                let s:server.path = expand('~/.vim/servers/bin/') . s:server.path
            endif
        endfor
        augroup VimLsp
            autocmd!
            autocmd User LspSetup call LspOptionsSet(#{semanticHighlight: v:true})
            autocmd User LspSetup call LspAddServer(filter(copy(s:servers), 'executable(v:val.path)'))
            autocmd User LspAttached setlocal noautocomplete
            autocmd User LspAttached nnoremap <buffer> gd :LspGotoDefinition<CR>
            autocmd User LspAttached nnoremap <buffer> gD :LspGotoDeclaration<CR>
            autocmd User LspAttached nnoremap <buffer> gr :LspShowReferences<CR>
            autocmd User LspAttached nnoremap <buffer> K :LspHover<CR>
            autocmd User LspAttached nnoremap <buffer> [d :LspDiag prev<CR>
            autocmd User LspAttached nnoremap <buffer> ]d :LspDiag next<CR>
            autocmd User LspAttached nnoremap <buffer> <leader>ld :LspDiag current<CR>
            autocmd User LspAttached nnoremap <buffer> <leader>lr :LspRename<CR>
            autocmd User LspAttached nnoremap <buffer> <leader>lf :LspFormat<CR>
            autocmd User LspAttached nnoremap <buffer> <leader>la :LspCodeAction<CR>
            autocmd User LspAttached nnoremap <buffer> <leader>ls :LspDocumentSymbol<CR>
        augroup END

    " Команды Vim в русской раскладке
    Plug 'powerman/vim-plugin-ruscmd'

    " Терминал в текущем окне
    Plug '~/.config/vim/vim-inplace-terminal'

    " Цветовая схема One Dark
    Plug 'joshdick/onedark.vim'
        set termguicolors

    " Иконки файлов в NERDTree и Airline
    Plug 'ryanoasis/vim-devicons'
        let g:WebDevIconsUnicodeDecorateFolderNodes = 1
        let g:DevIconsEnableFoldersOpenClose = 1
        let g:WebDevIconsUnicodeDecorateFolderNodesDefaultSymbol = "\uf07b"
        let g:DevIconsDefaultFolderOpenSymbol = "\uf07c"

    call plug#end()
    silent! colorscheme onedark
endif

" --- Опции ---
set number clipboard=unnamedplus
set mouse=a
if !empty($TMUX)
    set ttymouse=sgr
endif
set tabstop=4 shiftwidth=4 expandtab
set noswapfile autoread hidden

" --- Автодополнение ---
set wildmenu wildmode=longest:full,full
set autocomplete autocompletedelay=120
set complete=.,w,b completeopt=menuone,noinsert,noselect

" --- Терминал и буферы ---
tnoremap <C-]> <C-\><C-n>
tnoremap <leader>l <C-\><C-n>
nnoremap <leader>c :%bd!<CR>

" --- Git ---
nnoremap <leader>ga :!git commit -a --amend --no-edit<CR>
tnoremap <leader>ga git commit -a --amend --no-edit<CR>
