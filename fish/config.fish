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

# fzf 0.77+ ctrl-r columns: 1 = fixed date/time (%F %T), 2 = FZF_CTRL_R_TIMEFORMAT, 3.. = command
# show custom date/time (dd-mm-yyyy HH:MM:SS) + command
# 19 chars + tab lands on col 20 with the default tabstop 4 -> single space before the command
set -gx FZF_CTRL_R_TIMEFORMAT '%d-%m-%Y %H:%M:%S'
set -gx FZF_CTRL_R_OPTS '--with-nth=2..'
# the date column uses fish's comment color (red by default); same grey as the prompt's git info.
# also colors # comments typed on the command line
set -g fish_color_comment 6c6c6c

# empty disables the alt-c cd widget
set -gx FZF_ALT_C_COMMAND ''

# -----------------fzf-----------------

if status is-interactive
    # no "Welcome to fish..." message on startup
    set -g fish_greeting

    # -----------------aliases-----------------

    # aliases (not abbr) so short commands recalled from history still run
    alias pn pnpm
    alias lg lazygit
    alias vim nvim
    alias c clear

    # -----------------aliases-----------------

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

    # ctrl+shift+` in rex sends f11 -> replace the command line with fvim and run it
    bind -M insert f11 'commandline fvim; commandline -f execute'
    bind -M default f11 'commandline fvim; commandline -f execute'

    # vv in normal mode edits the command line in $EDITOR, like zsh-vi-mode:
    # the first v enters visual mode, the second v (in visual) opens the editor
    # (replaces fish's default "v exits visual"; escape still exits visual)
    bind -M visual -m default v end-selection edit_command_buffer

    # y in visual also copies to the system clipboard (pbcopy), not just fish's kill ring
    # (fish's default only does that for "+y / "*y); kill ring kept so p still pastes it
    bind -M visual -m default y fish_clipboard_copy fish_vi_yank_selection end-selection repaint-mode

    # aerospace eats alt-e / alt-v, so drop fish's default editor bindings on them
    for mode in default insert visual
        bind --preset -M $mode -e alt-e alt-v
    end

    # -----------------vi-mode-----------------

    # -----------------fzf-----------------

    # ctrl-r history, ctrl-t files (normal and vi insert mode)
    fzf --fish | source

    # fzf 0.76 stopped merging history from other open sessions before ctrl-r
    function fzf-history-merged
        test -z "$fish_private_mode"; and builtin history merge
        fzf-history-widget
    end
    bind -M insert ctrl-r fzf-history-merged
    bind -M default ctrl-r fzf-history-merged

    # -----------------fzf-----------------

    # -----------------zoxide-----------------

    # zi hardcodes --border=sharp unless _ZO_FZF_OPTS is set, and setting it replaces
    # FZF_DEFAULT_OPTS + zoxide's own flags, so: our fzf style + zoxide's defaults, rounded
    set -gx _ZO_FZF_OPTS "$FZF_DEFAULT_OPTS
      --exact --no-sort --cycle --keep-right --tabstop=1 --exit-0
      --height=45% --info=inline --layout=reverse
      --bind=ctrl-z:ignore,btab:up,tab:down
      --preview='CLICOLOR_FORCE=1 ls -Cp {2..}'
      --preview-window=down,30%,border-rounded"

    zoxide init fish | source

    # -----------------zoxide-----------------
end
