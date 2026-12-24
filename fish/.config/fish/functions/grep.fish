function grep --wraps=grep --description 'ugrep with grep syntax'
    ugrep -G --hidden --color=auto $argv
end
