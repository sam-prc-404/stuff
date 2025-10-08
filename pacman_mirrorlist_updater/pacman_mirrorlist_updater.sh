sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.backup &&
sudo pacman -S reflector --needed &&
sudo reflector --protocol https --latest 10 --sort rate --save /etc/pacman.d/mirrorlist &&
sudo pacman -Syy

