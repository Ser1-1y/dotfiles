function push-dot-configs -a message --description 'commit and push dotfile changes to github'
    set -l repo ~/.dotfiles
    test -n "$message"; or set message "update"

    if test -n "$(git -C $repo status --porcelain)"
        git -C $repo status --short
        read -l -P 'Commit and push these changes to the public repo? [y/N] ' answer; or return 1
        string match -qi y -- $answer; or return 1
        git -C $repo add -A; and git -C $repo commit -m "$message"; or return
    end

    git -C $repo push $argv[2..]
end
