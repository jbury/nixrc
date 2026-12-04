# nixrc

NixOS, NixOS-WSL and nix-darwin configs for my machines, with home-manager wired in as a NixOS module.

## Hosts

| Host      | Kind                            | Template                         |
|-----------|---------------------------------|----------------------------------|
| `gwyn`    | NixOS-WSL                       | `hosts/templates/WslHost.nix`    |
| `lautrec` | NixOS laptop (Framework 13 AMD) | `hosts/templates/NixosHost.nix`  |
| `seath`   | nix-darwin (WIP)                | `hosts/templates/DarwinHost.nix` |

## Layout

- `flake.nix`: inputs, and one `nixosConfigurations`/`darwinConfigurations` entry per host.
- `nix-pkgs.nix`: nixpkgs config shared by every host (unfree allowlist, overlays).
- `lib/`: small helpers (`mkOpt`, `mkOptDef`, `mkBoolOptDef`, ...) passed in as `jbury-lib`.
- `hosts/default.nix`: declares `jbury.nixrc.hostSettings` (user, hostname, `hasDesktop`, state versions, ...), the knobs most other modules key off, plus system-wide defaults.
- `hosts/templates/`: one per machine type; each profile imports exactly one.
- `hosts/modules/`: system modules, toggled via `jbury.nixrc.hosts.modules.<name>.enable`.
- `hosts/profiles/<host>/`: per-machine settings and hardware config.
- `home/nixos-module.nix`: turns `hostSettings` into `homeSettings` and loads home-manager and stylix.
- `home/`: home-manager modules, toggled via `jbury.nixrc.home.modules.<path>.enable`.

## Usage

```sh
nrf switch        # sudo nixos-rebuild --flake $NIXRC_DIR#<hostname> switch
refl              # nix flake update
nix flake check   # build every host for the current platform
```

Indent with tabs (see `.editorconfig`).
