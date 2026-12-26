set -g fish_greeting ""

# ==============================
# Basic
# ==============================
alias c='clear'
alias cat='bat'
alias e='exit'
alias q='exit'
alias reload='source ~/.config/fish/config.fish ; kitty @ load-config'
alias ls="eza -1h -s modified -r --icons=always --group-directories-first"
alias gnomebackup="dconf dump / > ~/hobbyist-dotfiles/Gnome/gnome-settings-backup.conf && notify-send 'Gnome settings backed up'"
# alias bip="pacman -Qqe > ~/hobbyist-dotfiles/Configs/installed-pkg/pkglist.txt && echo 'Package names backed up'"
alias wabot='cd ~/wa-bot && node --env-file=.env bot.js'

# ==============================
# Navigation
# ==============================
alias b='cd ..'
alias h='cd'
alias d='cd ~/Downloads'

# ==============================
# Fedora (dnf)
# ==============================
alias dnfup='sudo dnf upgrade --refresh -y'
alias dnfi='sudo dnf install -y'
alias dnfr='sudo dnf remove -y'

# ==============================
# Debian based
# ==============================
alias aptup='sudo apt update && sudo apt upgrade -y'
alias apti='sudo apt install -y'
alias aptr='sudo apt remove -y'

# ==============================
# Arch based
# ==============================
alias pacup='sudo timeshift --create --comments "Before update" --tags O && yay -Syu --answerclean None --answerdiff None --noconfirm'
alias paci='yay -S --needed --answerclean None --answerdiff None --noconfirm'
alias pacs='yay -Ss'
alias pacr='yay -Rns --noconfirm'

# ==============================
# Power control
# ==============================
alias logout='loginctl terminate-user $USER'
alias reboot='systemctl reboot'
alias off='systemctl poweroff'
alias suspend='systemctl suspend ; bash ~/.config/hypr/randomwall.sh'

# ==============================
# System
# ==============================
alias grubup='sudo grub-mkconfig -o /boot/grub/grub.cfg'
alias ts='sudo timeshift --create --comments "Manual" --tags O'
alias tsd='sudo timeshift --delete-all'
alias tsl='sudo timeshift --list'
alias timeshift='sudo timeshift-gtk'
alias gparted='sudo -E gparted'
alias ff='fastfetch'
alias nixup='sudo nixos-rebuild switch --upgrade'
alias plasma='dbus-run-session startplasma-wayland'
# ==============================
# Network
# ==============================
alias wifi='nmtui'
alias bt='bluetui'
alias gc='git clone'
alias send='bash ~/.config/Scripts/kde-send.sh'

# zoxide init fish | source

set -x VISUAL nvim
set -x EDITOR nvim
