# tuffOS

A lightweight Arch Linux desktop spin with universal hardware support (Intel & AMD), pre-configured **i3 + Polybar + Kitty + Neovim**, and out-of-the-box service setup.

## Editions

| Package | What you get |
| :--- | :--- |
| **`tuffos-minimal`** | Bare Arch + kernel, Intel/AMD microcode, GRUB, NetworkManager, SSH, zram, Neovim, Git |
| **`tuffos-working`** | Minimal + Xorg, Mesa, auto GPU driver detection, `ly`, i3, Polybar, Kitty, Firefox, PipeWire, Bluetooth |
| **`tuffos-multi`** | Working + Deskflow, Moonlight, Samba (multi-device mode) |

---

## Option 1: Fresh Install (Bootable USB)

1. Download **`tuffos-*-x86_64.iso`** from the [Releases](https://github.com/nickelmagnet/TuffOS/releases) page.
2. Download it like a normal .iso

---

## Option 2: Install on Existing Arch Linux

1. Open `/etc/pacman.conf`:
   ```sudo nvim /etc/pacman.conf```
2. Add the `[tuffos]` repository right **above** `[core]`:
   ```
    [tuffos]
   SigLevel = Never
   Server = https://nickelmagnet.github.io/TuffOS
   ```
3. Sync and install your preferred edition:
   ``` sudo pacman -Syu tuffos-working ```
   *(Replace `tuffos-working` with `tuffos-minimal` or `tuffos-multi` if preferred).*
4. Reboot into `tuffOS`:
   ``` reboot
   ```

---

## Option 3 : Special option 
 Install arch first then use option 1
