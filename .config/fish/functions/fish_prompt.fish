# Hand-built prompt mirroring ~/.config/nushell/prompt.nu (itself a port
# of the fish/hydro setup this replaces): blue prompt, green pwd, yellow
# git, symbols > * ↑ ↓, single-line, duration shown only when >= 1000ms.
function fish_prompt
    set -l last_status $status

    # --- pwd segment ---
    set -l cwd $PWD
    set -l display
    if test "$cwd" = "$HOME"
        set display "~"
    else if string match -q "$HOME/*" -- "$cwd"
        set display "~"(string sub -s (math (string length -- "$HOME") + 1) -- "$cwd")
    else
        set display "$cwd"
    end

    set -l root (command git rev-parse --show-toplevel 2>/dev/null)
    set -l parts (string split / -- "$display")

    set -l pwd_segment
    if test (count $parts) -le 1
        set pwd_segment (set_color --bold green)"$display"(set_color normal)
    else
        set -l last $parts[-1]
        set -l head $parts[1..-2]
        set -l truncated
        for p in $head
            if test -z "$p" -o "$p" = "~"
                set -a truncated "$p"
            else
                set -a truncated (string sub -l 1 -- "$p")
            end
        end
        set -l sep (set_color brblack)"/"(set_color normal)
        set -l head_str (string join "$sep" -- $truncated)
        set -l last_colored
        if test -n "$root"
            set last_colored (set_color --bold green)"$last"(set_color normal)
        else
            set last_colored (set_color green)"$last"(set_color normal)
        end
        set pwd_segment (set_color green)"$head_str""$sep""$last_colored"
    end

    # --- git segment ---
    set -l git_segment ""
    set -l branch (command git symbolic-ref --short HEAD 2>/dev/null)
    if test -z "$branch"
        set branch (command git describe --tags --exact-match 2>/dev/null)
    end
    if test -z "$branch"
        set -l sha (command git rev-parse --short HEAD 2>/dev/null)
        if test -n "$sha"
            set branch "@$sha"
        end
    end

    if test -n "$branch"
        set -l dirty ""
        set -l status_out (command git status --porcelain 2>/dev/null | string collect)
        if test -n "$status_out"
            set dirty "*"
        end

        set -l ahead ""
        set -l behind ""
        set -l ab (command git rev-list --left-right --count '@{upstream}...HEAD' 2>/dev/null)
        if test $status -eq 0
            set -l ab_parts (string split \t -- "$ab")
            if test (count $ab_parts) -eq 2
                set -l behind_n $ab_parts[1]
                set -l ahead_n $ab_parts[2]
                test "$ahead_n" -gt 0 2>/dev/null; and set ahead "↑$ahead_n"
                test "$behind_n" -gt 0 2>/dev/null; and set behind "↓$behind_n"
            end
        end

        set git_segment " "(set_color yellow)"$branch""$dirty""$ahead""$behind"(set_color normal)
    end

    # --- duration segment ---
    set -l duration_segment ""
    set -l dur 0
    if set -q CMD_DURATION
        set dur $CMD_DURATION
    end
    if test "$dur" -ge 1000
        set -l total_seconds (math --scale=0 "$dur / 1000")
        set -l hours (math --scale=0 "$total_seconds / 3600")
        set -l minutes (math --scale=0 "($total_seconds % 3600) / 60")
        set -l seconds (math --scale=0 "$total_seconds % 60")

        set -l out ""
        if test "$hours" -gt 0
            set out "$out""$hours""h "
        end
        if test "$hours" -gt 0 -o "$minutes" -gt 0
            set out "$out""$minutes""m "
        end
        set out "$out""$seconds""s"

        set duration_segment " "(set_color brblack)"$out"(set_color normal)
    end

    # --- prompt indicator ---
    set -l indicator
    if test "$last_status" -eq 0
        set indicator (set_color blue)"> "(set_color normal)
    else
        set indicator (set_color red)"[$last_status] > "(set_color normal)
    end

    echo -n "$pwd_segment""$git_segment""$duration_segment"" ""$indicator"
end
