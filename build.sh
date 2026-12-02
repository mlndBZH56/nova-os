#!/bin/bash
# Compile l'ISO Nova OS. À lancer sur Debian/Ubuntu : sudo ./build.sh
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Lance : sudo ./build.sh"; exit 1; }
apt-get update && apt-get install -y live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools debian-archive-keyring debian-keyring
[ -e /usr/share/debootstrap/scripts/trixie ] || ln -s sid /usr/share/debootstrap/scripts/trixie
rm -rf work && mkdir work && cd work
lb config \
  --mode debian \
  --parent-mirror-bootstrap http://deb.debian.org/debian/ \
  --parent-mirror-chroot http://deb.debian.org/debian/ \
  --parent-mirror-binary http://deb.debian.org/debian/ \
  --mirror-bootstrap http://deb.debian.org/debian/ \
  --mirror-chroot http://deb.debian.org/debian/ \
  --mirror-binary http://deb.debian.org/debian/ \
  --security false \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --debian-installer none \
  --bootappend-live "boot=live components quiet splash locales=fr_FR.UTF-8 keyboard-layouts=fr timezone=Europe/Paris username=nova" \
  --iso-application "Nova OS" --iso-volume "NOVA_OS" \
  --binary-images iso-hybrid --compression zstd
cp ../overlay/package-lists/* config/package-lists/
mkdir -p config/hooks/live config/includes.chroot
cp ../overlay/hooks/live/* config/hooks/live/
cp -a ../overlay/includes.chroot/. config/includes.chroot/
# --- Fichiers cachés (dotfiles) recréés ici car perdus à l envoi sur GitHub ---
SK=config/includes.chroot/etc/skel; mkdir -p $SK/.config/autostart
cat > $SK/.zshrc <<'NOVAEOF'
eval "$(zoxide init zsh)"
alias ls='eza --icons' ll='eza -l --icons' cat='batcat' update='nova-update'
alias fd='fdfind'
fastfetch
NOVAEOF
cat > $SK/.config/kscreenlockerrc <<'NOVAEOF'
[Daemon]
Autolock=false
NOVAEOF
cat > $SK/.config/kdeglobals <<'NOVAEOF'
[General]
ColorScheme=BreezeDark
[Icons]
Theme=Papirus-Dark
[KDE]
LookAndFeelPackage=org.kde.breezedark.desktop
AnimationDurationFactor=0.6
NOVAEOF
cat > $SK/.config/autostart/nova-welcome.desktop <<'NOVAEOF'
[Desktop Entry]
Type=Application
Name=Bienvenue Nova OS
Exec=nova-welcome
Icon=start-here-kde
Categories=System;
NOVAEOF
cat > $SK/.config/autostart/nova-wallpaper.desktop <<'NOVAEOF'
[Desktop Entry]
Type=Application
Name=Nova wallpaper
Exec=nova-wallpaper
NOVAEOF
cat > $SK/.config/kwinrc <<'NOVAEOF'
[Compositing]
LatencyPolicy=Low
[Plugins]
blurEnabled=true
wobblywindowsEnabled=false
NOVAEOF
cat > $SK/.config/baloofilerc <<'NOVAEOF'
[Basic Settings]
Indexing-Enabled=false
NOVAEOF
chmod +x config/hooks/live/* config/includes.chroot/usr/local/bin/*
lb build
mv ./*.iso ../nova-os.iso
echo "ISO prête : nova-os.iso"
