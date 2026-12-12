if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="powerlevel10k/powerlevel10k"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-vi-mode fzf-tab)

source $ZSH/oh-my-zsh.sh

HISTSIZE=100000
SAVEHIST=$HISTSIZE

# -----------------aliases-----------------

alias pn=pnpm
alias lg=lazygit
alias vim=nvim

# -----------------aliases-----------------

# -----------------nvm-----------------

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

[ -f "/Users/vvvvvec1or/.ghcup/env" ] && source "/Users/vvvvvec1or/.ghcup/env" # ghcup-env
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# -----------------nvm-----------------

# -----------------pnpm-----------------

export PNPM_HOME="/Users/vvvvvec1or/Library/pnpm"
case ":$PATH:" in
  *":$PNPM_HOME:"*) ;;
  *) export PATH="$PNPM_HOME:$PATH" ;;
esac

# -----------------pnpm-----------------

# -----------------fzf-----------------

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export FZF_DEFAULT_COMMAND='fd -H -E .git --type f'
export FZF_DEFAULT_OPTS='--height ~100% --preview-window=down,70%'
export FZF_DEFAULT_OPTS=$FZF_DEFAULT_OPTS'
  --color=fg:-1,fg+:#ffffff,bg:-1,bg+:#262626
  --color=hl:#3b82f6,hl+:#60a5fa,info:#71717a,marker:#10b981
  --color=prompt:magenta,spinner:magenta,pointer:magenta,header:#10b981
  --color=border:#71717a,label:#aeaeae,query:#d9d9d9
  --border="rounded" --border-label="" --preview-window="border-rounded" --prompt="(ﾉ◕ヮ◕)ﾉ*:･ﾟ✧: "
  --marker="$" --pointer="|" --separator="~" --scrollbar="|"'

export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="
  --preview 'bat --style numbers,changes --color=always --line-range :500 {}'
  --bind 'ctrl-/:change-preview-window(hidden|)'"

# -----------------fzf-----------------

# -----------------bat-----------------

export BAT_THEME="Visual Studio Dark+"

# -----------------bat-----------------

# -----------------zoxide-----------------

eval "$(zoxide init zsh)"

# -----------------zoxide-----------------

. "$HOME/.local/bin/env"

my-open-vim() {
  BUFFER="vim"
  zle accept-line
}
zle -N my-open-vim

# -----------------zsh-vi-mode-----------------

ZVM_VI_EDITOR=nvim

ZVM_VI_HIGHLIGHT_FOREGROUND=#fafafa
ZVM_VI_HIGHLIGHT_BACKGROUND=#4f46e5
ZVM_VI_HIGHLIGHT_EXTRASTYLE=bold

ZVM_CURSOR_STYLE_ENABLED=true
ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BEAM
ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BLOCK
ZVM_VISUAL_MODE_CURSOR=$ZVM_CURSOR_BLINKING_BLOCK

# to not use bck-i-search on insert mode
function zvm_after_init() {
  zvm_bindkey viins "^R" fzf-history-widget
  zvm_bindkey viins "^I" fzf-completion

  zvm_bindkey viins "\e[24~" my-open-vim
  zvm_bindkey vicmd "\e[24~" my-open-vim
}

# -----------------zsh-vi-mode-----------------

# -----------------zsh-autosuggestions-----------------

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#818cf8,bold,underline"

# -----------------zsh-autosuggestions-----------------


# -----------------fzf-tab-----------------

zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup

# -----------------fzf-tab-----------------

# -----------------tmux-----------------

export PATH=$PATH:~/Github/dotfiles/scripts

# -----------------tmux-----------------

export MANPAGER='nvim +Man!'

. "/Users/vvvvvec1or/.deno/env" # it appeared when I installed deno; idk why deno does it atm

# bun completions
[ -s "/Users/vvvvvec1or/.bun/_bun" ] && source "/Users/vvvvvec1or/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

export EDITOR="nvim"
