# nixos-config

Daily driver NixOS configuration managed with **Flakes**, **Home Manager**, and **Sway**.

## Overview

Declarative and reproducible setup for my personal workstation, built around a minimal Wayland desktop, automated theming, encrypted secrets, and modular Nix configurations.

### Highlights

- **OS & Kernel:** NixOS (`26.05`) running `linuxPackages_latest` with `systemd-boot` and `zramSwap`
- **Desktop & Display:** Sway (Wayland), `greetd` + `tuigreet`, Waybar, Fuzzel, SwayNC, Swaybg
- **Theming:** Stylix (dark polarity)
- **Secrets Management:** `sops-nix` + `age` (encrypted `secrets.yaml`, including user password hash)
- **Containers & VMs:** Docker and `virt-manager`
- **Gaming:** Steam (with `proton-ge-bin`) and GameMode
- **Audio & Printing:** PipeWire, MPD + `mpd-mpris` + `rmpc`, Flatpak, and Epson L3150 printer support
- **Portals & Screencasting:** `xdg-desktop-portal-wlr` (with `slurp` monitor selector) and `xdg-desktop-portal-gtk`

## Software & Dotfiles (Home Manager)

| Category | Tools |
| :--- | :--- |
| **Terminal & Editor** | Kitty, Nixvim, Bash (`.bashrc` + Fastfetch) |
| **File Manager & Browser** | Yazi, Firefox |
| **Media** | `mpv`, `yt-dlp` *(unstable)*, `pipe-viewer` *(unstable)*, `mpd`, `rmpc`, `mpc`, `imv`, `ffmpeg` |
| **Wayland Utilities** | Waybar, Fuzzel, SwayNC, `swaybg`, `grim`, `slurp`, `grimshot`, `wl-clipboard`, `libnotify`, `pavucontrol` |
| **Dev & System** | Git, SSH, `tree`, `wget`, `oo7-portal`, `gnome-control-center` |

## Repository Structure

```text
.
├── flake.nix                  # Flake inputs and outputs
├── flake.lock                 # Locked dependency versions
├── hosts/                     # Machine-specific configurations
├── common/
│   ├── configuration.nix      # Shared NixOS system configuration
│   ├── config/                # Shared system config files
│   ├── config-imports/        # Modular NixOS configs
│   │   ├── docker.nix
│   │   ├── flatpak.nix
│   │   ├── fonts.nix
│   │   ├── greetd_and_tuigreet.nix
│   │   ├── hardware-graphics.nix
│   │   ├── printer_EPSONL3150.nix
│   │   ├── sound.nix
│   │   └── virt-manager.nix
│   ├── secrets/               # sops-nix encrypted secrets (secrets.yaml)
│   └── Wallpapers/            # Stylix / desktop wallpapers
├── home-manager/
│   ├── home.nix               # Main Home Manager configuration
│   ├── config-imports-hm/     # Modular HM apps (git, ssh, nixvim, sway, kitty, yazi, firefox, mpd, swaync)
│   └── dotfiles/              # Linked dotfiles (.bashrc, waybar/style.css, rmpc/config.ron, yazi/keymap.toml)
├── LICENSE
└── README.md
```

## Usage

Clone the repository:

```bash
git clone [https://github.com/](https://github.com/)<seu-usuario>/nixos-config.git
cd nixos-config
```

Rebuild and switch to the configuration:

```bash
sudo nixos-rebuild switch --flake .#<hostname>
```

Update flake inputs:

```bash
nix flake update
```

### Secrets Setup

User credentials are encrypted with **sops-nix** and **age**. On a fresh installation, make sure your private age key is placed at `/var/lib/sops-nix/keys.txt` before rebuilding so `users/ocoye_password` can be decrypted.

## License

This project is released into the public domain under the [Unlicense](LICENSE).
