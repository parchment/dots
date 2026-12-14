# keybinds.fish
#
# Defines atuin's search functions (_atuin_search, _atuin_bind_up). The
# actual Ctrl+R / Up-arrow binding happens in config.fish, *after*
# fish_vi_key_bindings runs — fish_vi_key_bindings resets its mode tables
# when called, which would wipe out any binds set here since conf.d loads
# before config.fish.

if status is-interactive
    atuin init fish | source
end
