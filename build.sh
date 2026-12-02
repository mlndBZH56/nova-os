#!/bin/bash
# Compile l'ISO Nova OS. À lancer sur Debian/Ubuntu : sudo ./build.sh
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Lance : sudo ./build.sh"; exit 1; }
apt-get update && apt-get install -y live-build debootstrap squashfs-tools xorriso grub-pc-bin grub-efi-amd64-bin mtools dosfstools
rm -rf work && mkdir work && cd work
lb config \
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
lb build
mv ./*.iso ../nova-os.iso
echo "ISO prête : nova-os.iso"
