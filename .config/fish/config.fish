# config.fish
#
# Recreated from ~/.config/nushell (which itself was a port of this fish
# setup, back when it existed). Nushell's directory-aware history hinting
# and command-name completion (hinter.nu) have no equivalent here — fish
# provides history autosuggestion, tab completion, and valid/invalid
# command highlighting natively, so there's nothing to reimplement.
#
# See conf.d/ for env vars, abbreviations, and keybindings (auto-sourced
# by fish before this file runs).

# Disable the startup greeting.
set -g fish_greeting ""

# Vi keybindings. Cursor shape (line in insert mode, block in normal mode)
# switches automatically — fish_vi_key_bindings wires up fish_vi_cursor
# for that with no extra config needed.
fish_vi_key_bindings

# Fish already colors the command word red when it doesn't resolve on
# $PATH (fish_color_error) — just make resolved commands green to match
# the old setup.
set -g fish_color_command green

# Atuin — shell history search bound to Ctrl+R and Up arrow, mirrors the
# binding in ~/.config/nushell/config.nu. Must come after
# fish_vi_key_bindings above (see conf.d/keybinds.fish for why), and
# fish's `atuin init fish` doesn't bind any keys itself, so this always
# has to happen explicitly — there's no ATUIN_NOBIND equivalent to flip.
if status is-interactive
    bind \cr _atuin_search
    bind -M insert \cr _atuin_search

    bind up _atuin_bind_up
    bind -M insert up _atuin_bind_up
end

# Paths — order matches the old PATH precedence (later calls win).
fish_add_path -a $HOME/.local/bin
fish_add_path -a $HOME/.pi/agent/bin
fish_add_path -a $PNPM_HOME
fish_add_path -a $HOME/.cargo/bin

# Zoxide.
zoxide init fish | source

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
