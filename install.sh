#!/bin/bash

INSTALL=(
    '.local'
    '.config'
    '.xinitrc'
)

for i in ${INSTALL[@]}; do
    find $i -type f,l \
        ! -path '*/.git*' \
        ! -iname 'README*' \
        -exec cp -v -P --update=none --parents {} ~/ \;
done

echo "Fixing user paths in ~/.config/xfce4/xfconf"
find ~/.config/xfce4/xfconf/ \
    -type f -exec sed -i "s/home\/elaina/home\/$(whoami)/g" {} +

echo "Install complete"

