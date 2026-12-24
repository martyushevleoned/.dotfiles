if exists('g:loaded_inplace_terminal') || !has('terminal')
    finish
endif
let g:loaded_inplace_terminal = 1

command! -nargs=* -complete=shellcmd Term call inplace#term(<f-args>)

" :term / :terminal без аргументов — то же, что :Term
cnoreabbrev <expr> term getcmdtype() == ':' && getcmdline() == 'term' ? 'Term' : 'term'
cnoreabbrev <expr> terminal getcmdtype() == ':' && getcmdline() == 'terminal' ? 'Term' : 'terminal'
