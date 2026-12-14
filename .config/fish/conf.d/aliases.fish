# aliases.fish
#
# Abbreviations — mirrors $env.config.abbreviations in
# ~/.config/nushell/config.nu. Expand on space, same as nu's abbreviations.

if status is-interactive
    abbr -a helix hx
    abbr -a e helix

    abbr -a .. 'cd ..'
    abbr -a ... 'cd ../..'
    abbr -a y yazi

    abbr -a g git
    abbr -a lg lazygit

    abbr -a d docker
    abbr -a dc 'docker compose'
    abbr -a dps 'docker ps'

    abbr -a jqp 'jq .'                # pretty-print / reformat JSON
    abbr -a jqc 'jq -C . | less -R'   # colorized, paged JSON view

    abbr -a qh 'qsv headers'          # list CSV column headers
    abbr -a qc 'qsv count'            # row count
    abbr -a qt 'qsv table'            # aligned column view
    abbr -a qs 'qsv stats -e'         # quick per-column stats
end
