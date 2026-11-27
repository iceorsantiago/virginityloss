#!/usr/bin/env bash
# Optional user step for the native Zoom Flatpak on niri 26.04.
set -euo pipefail

repo_dir="$(cd "$(dirname "$0")/.." && pwd)"
config_home="${XDG_CONFIG_HOME:-$HOME/.config}"
files=(xdg-desktop-portal/niri-portals.conf xdg-desktop-portal-wlr/niri)

if ! dpkg-query -W -f='${Status}\n' xdg-desktop-portal-wlr 2>/dev/null | grep -qx 'install ok installed' ||
   ! command -v slurp >/dev/null; then
    echo 'Install the portal and picker first: sudo apt install xdg-desktop-portal-wlr slurp' >&2
    exit 1
fi

for file in "${files[@]}"; do
    target="$config_home/$file"
    if [[ -e "$target" || -L "$target" ]] && ! cmp -s "$repo_dir/config/$file" "$target"; then
        printf 'Move or merge your existing %s before running this step.\n' "$target" >&2
        exit 1
    fi
done

flatpak info --user us.zoom.Zoom >/dev/null
flatpak override --user --env=XDG_CURRENT_DESKTOP=GNOME us.zoom.Zoom
for file in "${files[@]}"; do
    target="$config_home/$file"
    if [[ ! -e "$target" ]]; then
        install -Dm644 "$repo_dir/config/$file" "$target"
    fi
done

systemctl --user restart xdg-desktop-portal-wlr.service xdg-desktop-portal.service
