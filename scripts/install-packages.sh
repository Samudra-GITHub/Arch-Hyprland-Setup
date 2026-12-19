#!/usr/bin/env bash
# Install the packages used by this setup. Without options it only reports.
# It never edits configuration, services, the bootloader or disks.
set -euo pipefail

OFFICIAL=(
    base-devel git github-cli jq fzf wget htop nano vim
    networkmanager wpa_supplicant network-manager-applet bluez bluez-utils
    pipewire pipewire-alsa pipewire-jack pipewire-pulse wireplumber
    gst-plugin-pipewire libpulse tuned tuned-ppd smartmontools xdg-utils
    gcc make cmake ninja cli11 vulkan-headers
    hyprland uwsm sddm dux-shell quickshell matugen
    wofi dolphin gwenview grim slurp accountsservice polkit-kde-agent
    xdg-desktop-portal-hyprland xdg-desktop-portal-gtk qt5-wayland qt6-wayland
    qt6-5compat qt6-svg qt6-multimedia qt6-multimedia-ffmpeg
    gst-plugins-base gst-plugins-good gst-plugins-bad gst-plugins-ugly
    kitty ghostty zsh discord spotify-launcher timeshift
)
MULTILIB=(steam)
# Intel-specific; only with --hardware
HARDWARE=(intel-ucode intel-media-driver vulkan-intel sof-firmware)
AUR=(google-chrome github-desktop-bin)

usage() {
    cat <<USAGE
Usage: ${0##*/} [--install] [--aur] [--hardware]
  (no options)  list missing packages, change nothing
  --install     install missing official packages (runs a full upgrade)
  --aur         install missing AUR packages with yay
  --hardware    include Intel-specific packages
USAGE
}

die() { echo "Error: $*" >&2; exit 1; }

install=false aur=false hardware=false
for arg in "$@"; do
    case $arg in
        --install) install=true ;;
        --aur) aur=true ;;
        --hardware) hardware=true ;;
        -h | --help) usage; exit 0 ;;
        *) usage >&2; die "unknown option: $arg" ;;
    esac
done

command -v pacman >/dev/null || die "pacman not found; this script is for Arch Linux"
(( EUID != 0 )) || die "run as your normal user, not root"

missing() {
    local p
    for p in "$@"; do
        pacman -Qq "$p" >/dev/null 2>&1 || printf '%s\n' "$p"
    done
}

wanted=("${OFFICIAL[@]}")
if $hardware; then wanted+=("${HARDWARE[@]}"); fi
repos=$(pacman-conf --repo-list) || die "cannot read the pacman configuration"
if grep -qx multilib <<<"$repos"; then
    wanted+=("${MULTILIB[@]}")
else
    echo "Note: multilib is not enabled; skipping ${MULTILIB[*]} (see docs/05-applications/entertainment.md)."
fi

mapfile -t need_official < <(missing "${wanted[@]}")
mapfile -t need_aur < <(missing "${AUR[@]}")
echo "Missing official packages (${#need_official[@]}): ${need_official[*]:-none}"
echo "Missing AUR packages (${#need_aur[@]}): ${need_aur[*]:-none}"

if $install && (( ${#need_official[@]} )); then
    echo "If asked for a Vulkan provider, choose the one that matches your GPU."
    sudo pacman -Syu --needed -- "${need_official[@]}"
fi

if $aur && (( ${#need_aur[@]} )); then
    command -v yay >/dev/null || die "yay not found (see docs/02-system-configuration/essential-packages.md)"
    yay -S --needed -- "${need_aur[@]}"
fi

if ! $install && ! $aur; then
    echo "Nothing was changed. Use --install and/or --aur to install."
fi
