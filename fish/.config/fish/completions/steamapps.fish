complete -c steamapps -f -n '__fish_is_first_arg' -a '(set -l d ~/.steam/steam/steamapps/; path filter -d -- $d(commandline -ct)* | string replace -- $d "" | string replace -r "\$" /)'
