# tuffOS

Arch-based custom desktop spin. Universal hardware support (Intel & AMD), pre-configured i3 + Polybar + Kitty + Neovim environment, and automatic service setup.

## Tiers

| Package | What you get |
| :--- | :--- |
| `tuffos-minimal` | Bare Arch + kernel, Intel/AMD microcode, GRUB, NetworkManager, SSH, zram, Neovim, Git |
| `tuffos-working` | Minimal + Xorg, Mesa, auto GPU driver detection, ly, i3, Polybar, Kitty, Firefox, PipeWire, Bluetooth |
| `tuffos-multi` | Working + Deskflow, Moonlight, Samba (multi-device mode) |

## Quick Start

```bash
chmod +x build-repo.sh
./build-repo.sh
```

Add the `[tuffos]` block from `pacman.conf.snippet` **above** `[core]` in `/etc/pacman.conf`, then install:

```bash
sudo pacman -Syu tuffos-working
sudo reboot
```
