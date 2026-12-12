function ghostzellij --description 'Open a ghostty window with a fresh zellij session (zellij port of ghosttmux)'
    ghostty $argv -e fish -c 'zellij -s zj$fish_pid'
end
