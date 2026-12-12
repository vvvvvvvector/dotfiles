# pure-style 2-line prompt, ported from ~/.p10k.zsh
#
#   ~/.local/share/nvim main* ⇡ 12s [N]
#   λ
#
# line 1: dir (blue), git (grey, * dirty, ⇣⇡ cyan), last cmd duration >= 5s (yellow), vi mode
# line 2: λ (magenta, red if the last command failed)
# accepted commands collapse to just "λ cmd" (p10k transient_prompt=always)

status is-interactive; or return

set -g fish_transient_prompt 1

# 256-color 242 from p10k
set -g __prompt_grey 6c6c6c

# git info is cached per prompt so vi mode switches (which repaint the prompt) don't re-run git
function __prompt_git_update --on-event fish_prompt --on-variable PWD
    set -g __prompt_git ''
    command -q git; or return

    set -l info (command git status --porcelain=v2 --branch --untracked-files=normal 2>/dev/null)
    or return

    set -l branch
    set -l oid
    set -l ahead 0
    set -l behind 0
    set -l dirty

    for line in $info
        switch $line
            case '# branch.head *'
                set branch (string sub -s 15 -- $line)
            case '# branch.oid *'
                set oid (string sub -s 14 -l 8 -- $line)
            case '# branch.ab *'
                set -l ab (string split ' ' -- $line)
                set ahead (string sub -s 2 -- $ab[3])
                set behind (string sub -s 2 -- $ab[4])
            case '#*'
            case '*'
                set dirty '*'
        end
    end

    # detached HEAD -> @commit
    if test "$branch" = '(detached)'
        set branch "@$oid"
    end

    set -l arrows
    test "$behind" -gt 0 2>/dev/null; and set arrows "$arrows⇣"
    test "$ahead" -gt 0 2>/dev/null; and set arrows "$arrows⇡"

    set -g __prompt_git (set_color $__prompt_grey)"$branch$dirty"(set_color normal)
    if test -n "$arrows"
        set __prompt_git "$__prompt_git "(set_color cyan)"$arrows"(set_color normal)
    end
end

# duration of the last command; cleared on an empty enter like p10k
function __prompt_duration_postexec --on-event fish_postexec
    set -g __prompt_duration_pending $CMD_DURATION
end

function __prompt_duration_update --on-event fish_prompt
    set -g __prompt_duration ''
    set -l ms $__prompt_duration_pending
    set -e __prompt_duration_pending

    test -n "$ms"; and test "$ms" -ge 5000; or return

    set -l s (math --scale=0 "$ms / 1000")
    set -l d (math --scale=0 "$s / 86400")
    set -l h (math --scale=0 "$s % 86400 / 3600")
    set -l m (math --scale=0 "$s % 3600 / 60")
    set s (math --scale=0 "$s % 60")

    set -l out
    test $d -gt 0; and set -a out {$d}d
    test $h -gt 0; and set -a out {$h}h
    test $m -gt 0; and set -a out {$m}m
    set -a out {$s}s

    set -g __prompt_duration (set_color yellow)"$out"(set_color normal)
end

# mode is drawn inside fish_prompt instead (fish repaints the whole prompt when it's empty)
function fish_mode_prompt
end

function __prompt_vi_mode
    switch $fish_bind_mode
        case default
            set_color magenta
            echo -n '[N]'
        case insert
            set_color $__prompt_grey
            echo -n '[I]'
        case replace replace_one
            set_color red
            echo -n '[R]'
        case visual
            set_color cyan
            echo -n '[V]'
        case '*'
            set_color $__prompt_grey
            echo -n "[$fish_bind_mode]"
    end
    set_color normal
end

function fish_prompt
    set -l last_status $status

    set -l char_color magenta
    test $last_status -ne 0; and set char_color red
    set -l char (set_color $char_color)'λ'(set_color normal)' '

    # transient: accepted lines keep only the prompt char
    if contains -- --final-rendering $argv
        echo -n $char
        return
    end

    set -l line1 (set_color blue)(prompt_pwd -d 0)(set_color normal)
    test -n "$__prompt_git"; and set -a line1 $__prompt_git
    test -n "$__prompt_duration"; and set -a line1 $__prompt_duration
    set -a line1 (__prompt_vi_mode)

    echo (string join ' ' -- $line1)
    echo -n $char
end
