# tpop (popup terminal) integration for zellij
# Keybinding lives in ~/.config/zellij/config.kdl (Ctrl+\ -> `tpop toggle`).

abbr --add -g tp 'tpop toggle'
# run a command in the popup session: tpr <cmd> [name]
abbr --add -g tpr 'tpop run'
# same, but without showing the popup
abbr --add -g tprs 'tpop run --silent'

# Popup sessions are named "popup-<parent session>". Remove the ones whose parent session is gone.
function tpop_clean --description 'Delete orphaned tpop popup sessions'
    set -l live (zellij list-sessions --no-formatting --short 2>/dev/null)
    for s in $live
        string match -q 'popup-*' -- $s; or continue
        set -l parent (string replace 'popup-' '' -- $s)
        contains -- $parent $live; or zellij delete-session --force $s
    end
end
