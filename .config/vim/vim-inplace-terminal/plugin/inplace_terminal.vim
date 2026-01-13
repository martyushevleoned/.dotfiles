if exists('g:loaded_inplace_terminal') || !has('terminal')
    finish
endif
let g:loaded_inplace_terminal = 1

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

command! -nargs=* -complete=shellcmd Term call term_start(empty(<q-args>) ? &shell : <q-args>,
    \ {'curwin': 1, 'term_finish': 'noclose', 'exit_cb': function('<SID>RestoreBuffer', [bufnr()])})

cnoreabbrev <expr> term getcmdtype() == ':' && getcmdline() == 'term' ? 'Term' : 'term'
cnoreabbrev <expr> terminal getcmdtype() == ':' && getcmdline() == 'terminal' ? 'Term' : 'terminal'
