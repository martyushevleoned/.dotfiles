" Терминал на месте текущего буфера, рядом — с деревом проекта

" Процесс завершился: окна с терминальным буфером возвращаются к предыдущему
" буферу, сам терминальный буфер закрывается
function! s:RestoreBuffer(previous, job, status) abort
    let terminal = ch_getbufnr(job_getchannel(a:job), 'out')
    if terminal <= 0 || !bufexists(a:previous)
        return
    endif
    for win in win_findbuf(terminal)
        call win_execute(win, 'buffer ' . a:previous)
    endfor
    execute 'bwipeout ' . terminal
endfunction

" Текущий буфер — дерево проекта (NERDTree)
function! s:IsTree(buf) abort
    return getbufvar(a:buf, '&filetype') ==# 'nerdtree'
endfunction

" Открыть терминал; аргумент — команда в оболочке (по умолчанию &shell):
" - текущий буфер — дерево проекта: терминал — как обычный буфер, в
"   отдельном окне внизу; после выхода вывод остаётся в буфере;
" - иначе: терминал открывается в текущем окне вместо буфера; после выхода
"   Vim возвращается к предыдущему буферу
function! inplace#term(...) abort
    let cmd = (a:0 && !empty(a:1)) ? a:1 : &shell
    if s:IsTree(bufnr('%'))
        execute 'terminal ++noclose ' . cmd
        wincmd J
        wincmd =
    else
        call term_start(cmd, {'curwin': 1, 'term_finish': 'noclose',
            \ 'exit_cb': function('s:RestoreBuffer', [bufnr('%')])})
    endif
endfunction
