set -g fish_greeting ""

# ==============================
# Basic
# ==============================
abbr --add c 'clear'
abbr --add cat 'bat'
abbr --add e 'exit'
abbr --add q 'exit'
abbr --add reload 'source ~/.config/fish/config.fish ; kitty @ load-config'
abbr --add ls "eza -1h -s modified -r --icons=always --group-directories-first"
abbr --add gnomebackup "dconf dump / > ~/hobbyist-dotfiles/Gnome/gnome-settings-backup.conf && notify-send 'Gnome settings backed up'"
# alias bip="pacman -Qqe > ~/hobbyist-dotfiles/Configs/installed-pkg/pkglist.txt && echo 'Package names backed up'"
abbr --add wabot 'cd ~/wa-bot && node --env-file=.env bot.js'

# ==============================
# Navigation
# ==============================
abbr --add b 'cd ..'
abbr --add h 'cd'
abbr --add d 'cd ~/Downloads'

# ==============================
# Fedora (dnf)
# ==============================
abbr --add dnfup 'sudo dnf upgrade --refresh -y'
abbr --add dnfi 'sudo dnf install -y'
abbr --add dnfr 'sudo dnf remove -y'

# ==============================
# Debian based
# ==============================
abbr --add aptup 'sudo apt update && sudo apt upgrade -y'
abbr --add apti 'sudo apt install -y'
abbr --add aptr 'sudo apt remove -y'

# ==============================
# Arch based
# ==============================
abbr --add pacup 'sudo timeshift --create --comments "Before update" --tags O && yay -Syu --answerclean None --answerdiff None --noconfirm'
abbr --add paci 'yay -S --needed --answerclean None --answerdiff None --noconfirm'
abbr --add pacs 'yay -Ss'
abbr --add pacr 'yay -Rns --noconfirm'

# ==============================
# Power control
# ==============================
abbr --add logout 'loginctl terminate-user $USER'
abbr --add reboot 'systemctl reboot'
abbr --add off 'systemctl poweroff'
abbr --add suspend 'systemctl suspend ; bash ~/.config/hypr/randomwall.sh'

# ==============================
# System
# ==============================
abbr --add grubup 'sudo grub-mkconfig -o /boot/grub/grub.cfg'
abbr --add ts 'sudo timeshift --create --comments "Manual" --tags O'
abbr --add tsd 'sudo timeshift --delete-all'
abbr --add tsl 'sudo timeshift --list'
abbr --add timeshift 'sudo timeshift-gtk'
abbr --add gparted 'sudo -E gparted'
abbr --add ff 'fastfetch'
abbr --add nixup 'sudo nixos-rebuild switch --upgrade'
abbr --add plasma 'dbus-run-session startplasma-wayland'
# ==============================
# Network
# ==============================
abbr --add wifi 'nmtui'
abbr --add bt 'bluetui'
abbr --add gc 'git clone'
abbr --add send 'bash ~/.config/Scripts/kde-send.sh'

set -x VISUAL nvim
set -x EDITOR nvim
