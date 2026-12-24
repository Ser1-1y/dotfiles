fish_add_path ~/.local/bin

if status is-interactive
    fastfetch
    starship init fish | source
end
