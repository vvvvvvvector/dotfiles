# pick a file with fzf and open it in nvim (from dmmulroy's fvim)
# fvim        -> pick from all files
# fvim foo    -> start with "foo" typed in the search
function fvim --description 'Pick a file with fzf and open it in nvim'
    set -l file (fd -H -E .git -t f | fzf --header 'Open File in Neovim' --query "$argv" \
        --preview 'bat --style numbers,changes --color=always --line-range :500 {}')
    # esc / ctrl-c in fzf -> don't open nvim
    or return

    nvim $file
end
