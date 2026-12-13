# Homebrew env, inlined from `brew shellenv fish`
# so fish doesn't start brew on every shell (~10ms). "00-brew" loads before
# 00-env.fish, which needs homebrew's fnm on PATH.
test -x /opt/homebrew/bin/brew; or return
set --global --export HOMEBREW_PREFIX "/opt/homebrew";
set --global --export HOMEBREW_CELLAR "/opt/homebrew/Cellar";
set --global --export HOMEBREW_REPOSITORY "/opt/homebrew";
fish_add_path --global --move --path "/opt/homebrew/bin" "/opt/homebrew/sbin";
if test -n "$MANPATH[1]"; set --global --export MANPATH '' $MANPATH; end;
if not contains "/opt/homebrew/share/info" $INFOPATH; set --global --export INFOPATH "/opt/homebrew/share/info" $INFOPATH; end;
