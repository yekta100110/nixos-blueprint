# NixOS Blueprint

A sanitized, modular **NixOS + Home Manager** architecture for reproducible developer workstations and self-hosted container infrastructure.

[![NixOS](https://img.shields.io/badge/NixOS-Flakes-0D1117?style=flat-square&logo=nixos&logoColor=5277C3)](#architecture)
[![Home Manager](https://img.shields.io/badge/Home%20Manager-Declarative-0D1117?style=flat-square)](#repository-layout)
[![License](https://img.shields.io/badge/License-MIT-0D1117?style=flat-square)](LICENSE)

---

## Architecture

```mermaid
flowchart LR
  F["flake.nix (Pinned Inputs)"] --> W["modules/workstation.nix (System Layer)"]
  F --> H["modules/home.nix (User Tooling & Shell)"]
  F --> S["modules/services.nix (Docker & Self-Hosted Services)"]
  W --> R["Reproducible Host Build"]
  H --> R
  S --> R
```

---

## Repository Layout

| File | Responsibility |
| :--- | :--- |
| [flake.nix](flake.nix) | Flake entry point pinning `nixpkgs` and `home-manager` |
| [modules/workstation.nix](modules/workstation.nix) | Base OS config: networking, SSH hardening, firewall, nix garbage collection |
| [modules/home.nix](modules/home.nix) | Declarative developer toolchain (Git, CLI utilities, shell environment) |
| [modules/services.nix](modules/services.nix) | Container runtime and declarative self-hosted service patterns |

---

## Design Principles

- **Pinned & Reproducible:** Every system package and user tool is version-locked in `flake.lock`.
- **Clean Separation:** Host-level system services stay in NixOS modules; developer dotfiles and CLI tools stay in Home Manager.
- **Zero Secrets in Git:** Credentials, SSH keys, and environment secrets are intentionally excluded and injected at runtime via external secret managers (`sops-nix` / `agenix` / runtime `.env`).
- **Atomic Rollbacks:** Every rebuild creates a bootable generation — broken updates revert in seconds.

---

## Usage (Template)

```bash
# Preview evaluation
nix flake check

# Switch configuration on a target host
sudo nixos-rebuild switch --flake .#workstation
```

---

## License

MIT
