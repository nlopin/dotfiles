# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/nlopin/.docker/bin"
# End of Docker Desktop section.

if status is-interactive
    # Commands to run in interactive sessions can go here
end
fish_add_path /opt/homebrew/bin
set -q GHCUP_INSTALL_BASE_PREFIX[1]; or set GHCUP_INSTALL_BASE_PREFIX $HOME ; set -gx PATH $HOME/.cabal/bin $PATH /Users/nlopin/.ghcup/bin # ghcup-env
fish_add_path /opt/homebrew/opt/llvm/bin

# Shared aliases (also used by zsh). Managed by chezmoi.
test -f ~/.config/shell/aliases.sh; and source ~/.config/shell/aliases.sh

# pnpm
set -gx PNPM_HOME "/Users/nlopin/Library/pnpm"
set -gx PATH "$PNPM_HOME/bin" $PATH
# pnpm end

set -gx PATH "/Users/nlopin/bin" $PATH

fzf --fish | source
/opt/homebrew/opt/mise/bin/mise activate fish | source

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
if test -f /Users/nlopin/miniconda3/bin/conda
    eval /Users/nlopin/miniconda3/bin/conda "shell.fish" "hook" $argv | source
else
    if test -f "/Users/nlopin/miniconda3/etc/fish/conf.d/conda.fish"
        . "/Users/nlopin/miniconda3/etc/fish/conf.d/conda.fish"
    else
        set -x PATH "/Users/nlopin/miniconda3/bin" $PATH
    end
end
# <<< conda initialize <<<


# Added by Antigravity
fish_add_path /Users/nlopin/.antigravity/antigravity/bin
