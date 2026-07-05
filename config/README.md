# Modular NixOS configuration

## Layout

```
.
├── flake.nix              # Flake inputs/outputs; entry point
├── flake.lock             # Pinned dependency revisions
├── .gitignore             # Excludes secrets, runtime state and build artifacts
├── hosts/
│   └── nixos/
│       ├── default.nix    # Imports hardware scan and system modules
│       └── hardware-configuration.nix
├── system/                # NixOS-level modules
│   ├── default.nix
│   ├── nix.nix            # Nix/flakes settings
│   ├── boot.nix           # Bootloader
│   ├── networking.nix     # Hostname, NetworkManager
│   ├── locale.nix         # Time zone, locale, console keymap
│   ├── users.nix          # User account
│   ├── packages.nix       # System-wide packages
│   ├── desktop.nix        # Hyprland, greetd, portals, polkit
│   ├── audio.nix          # PipeWire
│   ├── hardware.nix       # Graphics, Bluetooth
│   └── services.nix       # Keyring, SSH agent, direnv, flatpak
├── home/                  # home-manager modules
│   ├── default.nix
│   ├── shell.nix          # Zsh, starship, zoxide
│   ├── git.nix            # Git settings
│   └── dotfiles.nix       # Copies dotfiles/ -> ~/.config
├── dotfiles/              # App configs copied from ~/.config
└── scripts/
    └── sync-dotfiles.sh   # Helper to copy live configs back into the repo
```

## Rebuild

```bash
cd /etc/nixos
sudo nixos-rebuild switch --flake .#nixos
```

## Update dotfiles after editing live `~/.config`

During the transition, some apps are still configured via raw files. Run the
helper script to copy changes from your live `~/.config` back into the repo:

```bash
cd /etc/nixos
./scripts/sync-dotfiles.sh
sudo nixos-rebuild switch --flake .#nixos
```

Sync only specific folders:

```bash
./scripts/sync-dotfiles.sh hypr nvim
```

## Secrets removed from dotfiles

The following folders were removed from `dotfiles/` because they contain
runtime state or secrets and should not be tracked by Nix/Git:

- `pulse/` — contains the PulseAudio cookie.
- `mozilla/` — contains Firefox profiles with cookies, history and saved passwords.
- `go/telemetry/` — Go telemetry state.

If you re-add dotfiles, keep secrets out. Use `sops-nix` or `agenix` for any
secrets that *must* be in the repo.

## Hyprland from upstream flake

`system/desktop.nix` uses the Hyprland package from the official `hyprland`
flake input rather than the one in nixpkgs.

## Update flake inputs

```bash
nix flake update
sudo nixos-rebuild switch --flake .#nixos
```
