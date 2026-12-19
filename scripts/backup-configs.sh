#!/usr/bin/env bash
# Copy the live configuration into a new timestamped folder. Reads only the originals.
# Backups can contain personal data: keep them outside this repository.
set -euo pipefail
umask 077

die() { echo "Error: $*" >&2; exit 1; }

base=$HOME/config-backups
case ${1-} in
    "") (( $# == 0 )) || die "empty argument" ;;
    --to)
        (( $# == 2 )) && [[ -n $2 ]] || die "--to needs exactly one folder"
        base=$2 ;;
    -h | --help) echo "Usage: ${0##*/} [--to FOLDER]"; exit 0 ;;
    *) die "unknown option: $1" ;;
esac

repo=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
target=$(realpath -m -- "$base")
[[ $target/ != "$repo"/* ]] || die "choose a folder outside the repository"

mkdir -p -- "$target"
dest=$target/$(date +%Y%m%d-%H%M%S)
mkdir -- "$dest" "$dest/home"   # fails rather than overwrite

items=(
    .config/hypr .config/kitty .config/dms .config/environment.d/90-dms.conf
    .config/qylock/theme .zshrc .p10k.zsh
)

cd "$HOME"
failed=0
for item in "${items[@]}"; do
    if [[ -e $item ]]; then
        if cp -aL --parents -- "$item" "$dest/home/"; then
            echo "saved    ~/$item"
        else
            echo "FAILED   ~/$item (see the message above, e.g. a broken symlink)" >&2
            failed=1
        fi
    else
        echo "skipped  ~/$item (not found)"
    fi
done

# System file: kept apart so restoring home/ never touches /etc
if [[ -r /etc/sddm.conf.d/theme.conf ]]; then
    mkdir -p "$dest/system"
    cp -- /etc/sddm.conf.d/theme.conf "$dest/system/sddm-theme.conf"
    echo "saved    /etc/sddm.conf.d/theme.conf"
fi

(( failed == 0 )) || die "backup in $dest is INCOMPLETE"
echo "Backup written to $dest"
