# mango-faded-dusk

![preview](assets/preview.png)

My MangoWM setup on Arch, using the Faded Dusk palette across mango, waybar,
foot and rofi.

Personal configs. Take what you want.

## Contents

- `.config/mango`: MangoWM
- `.config/waybar`: bar, style and scripts
- `.config/foot`: terminal
- `.config/rofi`: launcher and Faded Dusk theme
- `.vimrc`, `.vim/colors/faded-dusk.vim`: vim
- `walls/faded-dusk.png`: current wallpaper
- `.local/share/fonts/gallant12x22.ttf`: font
- `install.sh`: installer

## Screenshots

| fastfetch | editing |
| --- | --- |
| ![fastfetch](assets/preview-fastfetch.png) | ![editing](assets/preview-editing.png) |

## Install

```sh
git clone https://github.com/l4mm/mango-faded-dusk.git
cd mango-faded-dusk
./install.sh
```

The script symlinks the configs into `$HOME` and moves anything it replaces to
`~/.mango-faded-dusk-backup-<timestamp>`. Use `./install.sh --copy` to copy the
files instead.

The wallpaper is installed to the path MangoWM expects:
`~/walls/wallpaper-collection/wall/pallette/normal/4.png`.

## Keybinds

| Keys | Action |
| --- | --- |
| `Alt+Space` | rofi launcher |
| `Alt+Return` / `Alt+Q` | foot |
| `Alt+W` | close window |
| `Super+E` | foot + yazi |
| `Super+R` | reload MangoWM |
| `Super+Tab` | workspace overview |
| `Alt+h/j/k/l` | focus window |
| `Super+Shift+Arrows` | move window |
| `Alt+Backslash` | toggle floating |
| `Super+1..9` / `Alt+1..9` | view tag / move window to tag |
| `Print` | screenshot region to clipboard |

## Notes

- Keyboard is ABNT2 (`br` / `abnt2`). Change it in `.config/mango/config.conf`.
- Autostarts `waybar`, `swaybg` with the wallpaper, and `gammastep -O 4000`.
- Wayland only. No X11/dwm setup here.

## Apps

- **yazi**: file manager (`Super+E`)
- **librewolf**: browser
- **mksh**: login shell

## Packages

```sh
sudo pacman -S waybar foot rofi vim swaybg gammastep \
  pipewire wireplumber brightnessctl grim slurp wl-clipboard pavucontrol
```
