function steamapps --description 'Go to the Steam library, or a folder inside it'
    cd ~/.steam/steam/steamapps/"$argv[1]"
end
