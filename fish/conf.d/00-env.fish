# PATH + env that zsh used to set up (.zprofile, .zshenv, .zshrc), so fish works
# even when started directly (not from zsh). "00-" makes it load before the other
# conf.d files and config.fish. fish_add_path skips dirs that don't exist or are
# already on PATH, so this is safe to load from inside zsh too.

# -----------------homebrew-----------------

/opt/homebrew/bin/brew shellenv fish | source

# -----------------homebrew-----------------

# -----------------cargo / bob (nvim) / uv-----------------

fish_add_path -g ~/.cargo/bin
source ~/.local/share/bob/env/env.fish
source ~/.local/bin/env.fish

# -----------------cargo / bob (nvim) / uv-----------------

# -----------------node (fnm)-----------------

# default node is `fnm default`; --use-on-cd switches to .nvmrc / .node-version on cd
fnm env --use-on-cd --shell fish | source

# -----------------node (fnm)-----------------

# -----------------pnpm / bun / deno-----------------

set -gx PNPM_HOME ~/Library/pnpm
set -gx BUN_INSTALL ~/.bun
fish_add_path -g $PNPM_HOME ~/.deno/bin $BUN_INSTALL/bin

# -----------------pnpm / bun / deno-----------------

# -----------------tmux scripts-----------------

# -P edits PATH itself, so -a really puts it at the end (like zsh did)
fish_add_path -a -P ~/Github/dotfiles/scripts

# -----------------tmux scripts-----------------

# -----------------bat-----------------

set -gx BAT_THEME "Visual Studio Dark+"

# -----------------bat-----------------
