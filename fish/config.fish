# -----------------env-----------------

set -gx EDITOR nvim
set -gx MANPAGER 'nvim +Man!'

# -----------------env-----------------

# -----------------fzf-----------------

set -gx FZF_DEFAULT_COMMAND 'fd -H -E .git --type f'
set -gx FZF_DEFAULT_OPTS '--height ~100% --preview-window=down,70%
  --color=fg:-1,fg+:#ffffff,bg:-1,bg+:#262626
  --color=hl:#3b82f6,hl+:#60a5fa,info:#71717a,marker:#10b981
  --color=prompt:magenta,spinner:magenta,pointer:magenta,header:#10b981
  --color=border:#71717a,label:#aeaeae,query:#d9d9d9
  --border="rounded" --border-label="" --preview-window="border-rounded" --prompt="(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧: "
  --marker="$" --pointer="|" --separator="~" --scrollbar="|"'

set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
set -gx FZF_CTRL_T_OPTS "
  --preview 'bat --style numbers,changes --color=always --line-range :500 {}'
  --bind 'ctrl-/:change-preview-window(hidden|)'"

# empty disables the alt-c cd widget
set -gx FZF_ALT_C_COMMAND ''

# -----------------fzf-----------------

if status is-interactive
    # -----------------abbreviations-----------------

    # abbr expands in place on space/enter, so history keeps the real command
    abbr -a tc clear
    abbr -a pn pnpm
    abbr -a lg lazygit
    abbr -a vim nvim

    # -----------------abbreviations-----------------

    # -----------------vi-mode-----------------

    # same cursors as zsh-vi-mode had: blinking beam in insert, blinking block otherwise
    # set before enabling vi mode so the very first prompt already uses them
    set -g fish_cursor_default block blink
    set -g fish_cursor_insert line blink
    set -g fish_cursor_replace_one underscore blink
    set -g fish_cursor_visual block blink

    # text selected in visual mode: light text on indigo, bold (zsh-vi-mode colors)
    set -g fish_color_selection fafafa --background=4f46e5 --bold

    # must come before anything that adds its own bindings (fzf below)
    fish_vi_key_bindings

    # ctrl+` in ghostty/rex sends f12 -> replace the command line with nvim and run it
    bind -M insert f12 'commandline nvim; commandline -f execute'
    bind -M default f12 'commandline nvim; commandline -f execute'

    # -----------------vi-mode-----------------

    # -----------------fzf-----------------

    # ctrl-r history, ctrl-t files (normal and vi insert mode)
    fzf --fish | source

    # -----------------fzf-----------------

    # -----------------zoxide-----------------

    zoxide init fish | source

    # -----------------zoxide-----------------
end
