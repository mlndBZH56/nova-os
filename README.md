# Nova OS

Distribution Linux faite par IA : Debian 13 + KDE Plasma, thème sombre, optimisée pour la réactivité.

**Inclus** : zram (zstd), BBR, ordonnanceur I/O adapté (NVMe/SSD/HDD), earlyoom, irqbalance, thermald,
power-profiles, pare-feu activé, Flatpak/Flathub, Timeshift, installateur Calamares, jeux (gamemode, mangohud),
outils dev (git, zsh, ripgrep, bat, fzf, eza, neovim), Firefox, LibreOffice, VLC.
**Outils maison** : `nova-update`, `nova-clean`, `nova-boost`, `nova-info`, écran de bienvenue.

## Option A : compiler dans le cloud depuis Windows (sans rien installer)
1. Crée un dépôt GitHub privé, envoie-y ce dossier (glisser-déposer dans l'interface web).
2. Onglet **Actions** > *Build Nova OS ISO* > **Run workflow**.
3. Après ~40 min, télécharge l'artefact `nova-os-iso`.

## Option B : compiler en local (Debian/Ubuntu, WSL2 déconseillé)
`sudo ./build.sh` (20 Go libres, ~40 min) → `nova-os.iso`

## Tester sur Windows
- **VirtualBox** : nouvelle VM Linux Debian 64-bit, 4 Go RAM, 30 Go disque, **activer EFI**, monter l'ISO.
- Sur vrai PC : **Rufus** (mode DD) sur une clé USB, puis démarrer dessus.
Login : utilisateur `nova`, mot de passe `live`.
