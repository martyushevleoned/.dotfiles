function fish_prompt
    set -l last_status $status
    set -l arrow 98c379
    test $last_status -ne 0; and set arrow e06c75

    printf '%s%s %s❯%s ' (set_color 61afef) (prompt_pwd -d 0) (set_color $arrow) (set_color normal)
end
