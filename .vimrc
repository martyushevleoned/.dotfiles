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

    " Терминал: на месте текущего буфера, рядом — с деревом проекта
    Plug '~/.config/vim/vim-inplace-terminal'

    " Цветовая схема One Dark
    Plug 'joshdick/onedark.vim'
        set termguicolors

    call plug#end()
    silent! colorscheme onedark
endif

" --- Строка вкладок: список буферов, как bufferline в Neovim ---
" Каждый буфер — номер и имя; текущий выделен, изменённые — со знаком «+».
" Терминал — обычный буфер, показывается здесь же.
function! BufferlineTabline() abort
    let cur = bufnr('%')
    let line = ''
    for b in getbufinfo({'buflisted': 1})
        let name = empty(b.name) ? '[No Name]' : fnamemodify(b.name, ':t')
        let modified = b.changed && getbufvar(b.bufnr, '&buftype') !=# 'terminal'
        let line .= (b.bufnr ==# cur ? '%#TabLineSel#' : '%#TabLine#')
        let line .= b.bufnr . ' ' . name . (modified ? '+' : '') . '%#TabLine#   '
    endfor
    return line
endfunction
set showtabline=2
set tabline=%!BufferlineTabline()
" F1-F9 — переход к буферу с таким номером (как дефолт bufferline)
for i in range(1, 9)
    execute 'nnoremap <silent> <F' . i . '> :buffer ' . i . '<CR>'
endfor

" --- Опции ---
let mapleader = '\'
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

" --- Терминал ---
" (плагин vim-inplace-terminal): если текущий буфер — файл, терминал
" открывается в его месте; если — дерево проекта, в отдельном окне внизу.
" В обоих случаях терминальный буфер виден в строке вкладок и закрывается
" :bd как любой другой.
nnoremap <silent> <leader>t :call inplace#term()<CR>
" Выход из режима терминала — в нормальный
tnoremap <C-]> <C-\><C-n>
tnoremap <leader>l <C-\><C-n>
" Закрыть текущий буфер (терминальный — вместе с процессом)
nnoremap <silent> <leader>c :bd!<CR>

" --- Git ---
nnoremap <leader>ga :!git commit -a --amend --no-edit<CR>
tnoremap <leader>ga git commit -a --amend --no-edit<CR>
