#!/usr/bin/env bash
# Builds every tuffOS package into ./repo and (re)creates the pacman repo db.
# Run as your normal user (makepkg refuses root). Needs: base-devel.
set -euo pipefail
cd "$(dirname "$0")"

[ "$(id -u)" -ne 0 ] || { echo "don't run this as root"; exit 1; }

REPO="${REPO:-$PWD/repo}"
mkdir -p "$REPO"

for d in tuffos-release tuffos-config tuffos-minimal tuffos-working tuffos-multi; do
  echo "==> $d"
  ( cd "$d" && PKGDEST="$REPO" makepkg -cdf --noconfirm )
done

repo-add -R "$REPO/tuffos.db.tar.zst" "$REPO"/*.pkg.tar.zst
echo
echo "done. repo is at $REPO"
