#!/bin/sh
# Install mango-faded-dusk into $HOME.
set -eu

REPO_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BACKUP_DIR="$HOME/.mango-faded-dusk-backup-$(date +%Y%m%d-%H%M%S)"
MODE=symlink
DID_BACKUP=0

usage() {
  echo "usage: $0 [--copy]"
  echo "  --copy  copy files instead of symlinking them"
}

case "${1:-}" in
  --copy) MODE=copy ;;
  -h|--help) usage; exit 0 ;;
  "") ;;
  *) usage >&2; exit 1 ;;
esac

[ -f "$REPO_DIR/.config/mango/config.conf" ] || {
  echo "error: run this script from the mango-faded-dusk repo" >&2
  exit 1
}

backup() {
  [ -e "$1" ] || [ -L "$1" ] || return 0
  rel=${1#"$HOME"/}
  mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
  mv "$1" "$BACKUP_DIR/$rel"
  DID_BACKUP=1
  echo "backup: $rel"
}

install_item() {
  src=$REPO_DIR/$1
  dest=$HOME/$2

  if [ "$MODE" = symlink ] && [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok: $2"
    return 0
  fi

  mkdir -p "$(dirname "$dest")"
  backup "$dest"

  if [ "$MODE" = copy ]; then
    cp -a "$src" "$dest"
    echo "copied: $2"
  else
    ln -sfn "$src" "$dest"
    echo "linked: $2"
  fi
}

install_item .config/mango .config/mango
install_item .config/waybar .config/waybar
install_item .config/foot .config/foot
install_item .config/rofi .config/rofi
install_item .vimrc .vimrc
install_item .vim/colors/faded-dusk.vim .vim/colors/faded-dusk.vim

install_item .local/share/fonts/gallant12x22.ttf .local/share/fonts/gallant12x22.ttf

# MangoWM expects the wallpaper at this path.
install_item walls/faded-dusk.png walls/wallpaper-collection/wall/pallette/normal/4.png

if command -v fc-cache >/dev/null 2>&1; then
  fc-cache -f >/dev/null 2>&1 || true
fi

if [ "$DID_BACKUP" -eq 1 ]; then
  echo "backups: $BACKUP_DIR"
else
  echo "done"
fi
