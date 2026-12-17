" =============================================================
" Конфиг vim — зеркало nvim (~/.config/nvim/init.lua)
" Минимум: только встроенные возможности, без плагинов
" =============================================================

" --- Опции (vim.opt из nvim) ---
set number                    " номера строк
set clipboard=unnamedplus     " выделение/вставка — системный буфер
set tabstop=4                 " ширина таба
set shiftwidth=4              " ширина автоотступа
set expandtab                 " табы = пробелы
set noswapfile                " без .swp-файлов
syntax enable                 " подсветка синтаксиса (в nvim — treesitter, в vim — встроенная)
set packpath+=$HOME/.dotfiles/.config/vim   " плагины-подмодули из dotfiles (pack/plugins/start/*)

" --- Терминал (аналоги <C-]> и \l из nvim) ---
" из встроенного терминала (:terminal) — в normal mode
tnoremap <C-]> <C-\><C-n>
tnoremap <leader>l <C-\><C-n>
" (scrollback=10000 из nvim в vim не имеет аналога)

" --- Буферы ---
nmap <leader>c :%bd!<CR>      " закрыть текущий буфер

" --- Поиск (аналог <leader>g из nvim: встроенный :grep + quickfix) ---
" рекурсивный grep по слову под курсором, результаты — в окне quickfix
nmap <leader>g :grep -rn <C-R>=expand('<cword>')<CR> .<CR>:copen<CR>

" --- Git (один в один с nvim) ---
" \ga — git commit -a --amend --no-edit
nmap <leader>ga :!git commit -a --amend --no-edit<CR>
tnoremap <leader>ga git commit -a --amend --no-edit<CR>
" \gs — git add . && git commit -am '' (курсор между кавычками)
nmap <leader>gs :!git add . && git commit -am ''<Left>
tnoremap <leader>gs git add . && git commit -am ''<Left>
