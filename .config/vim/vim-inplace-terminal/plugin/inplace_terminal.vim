function! s:Close(terminal, previous, job, status) abort
    if !bufexists(a:terminal)
        return
    endif
    let restore = buflisted(a:previous) ? 'buffer ' . a:previous : 'enew'
    for win in win_findbuf(a:terminal)
        call win_execute(win, restore)
    endfor
    execute 'bwipeout! ' . a:terminal
endfunction

function! s:Terminal(cmd) abort
    if &filetype ==# 'nerdtree'
        if winnr('$') == 1
            rightbelow vnew
        else
            wincmd p
        endif
    endif
    let previous = bufnr()
    execute 'terminal ++curwin ++noclose ' . a:cmd
    call job_setoptions(term_getjob(bufnr()), #{exit_cb: function('s:Close', [bufnr(), previous])})
    tnoremap <silent> <buffer> <C-C> <C-\><C-N>:call job_stop(term_getjob(bufnr()), 'hup')<CR>
endfunction

command! -nargs=* -complete=shellcmd Term call <SID>Terminal(<q-args>)

cnoreabbrev <expr> term getcmdtype() == ':' && getcmdline() ==# 'term' ? 'Term' : 'term'
cnoreabbrev <expr> terminal getcmdtype() == ':' && getcmdline() ==# 'terminal' ? 'Term' : 'terminal'
