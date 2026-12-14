# env.fish
#
# Environment variables — mirrors ~/.config/nushell/env.nu.

# Editor + terminal
set -gx EDITOR hx
set -gx TERMINAL ghostty

# Package managers
set -gx PNPM_HOME $HOME/.local/share/pnpm

# fzf
if command -q fzf
    set -gx FZF_DEFAULT_OPTS "--height 40% --layout=reverse --border"
    if command -q fd
        set -gx FZF_DEFAULT_COMMAND "fd --type f --hidden --follow --exclude .git"
    end
end
