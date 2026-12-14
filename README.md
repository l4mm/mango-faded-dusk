# MangoWM + Faded Dusk

![preview](assets/preview.png)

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

## Keybinds

| Keys | Action |
| --- | --- |
| `Alt+Space` | launcher |
| `Alt+Q` | foot |
| `Alt+W` | close |
| `Super+E` | foot + yazi |
| `Super+R` | reload mango |
| `Super+Tab` | overview |
| `Alt+hjkl` | focus |
| `Super+Shift+arrows` | move window |
| `Alt+\` | toggle float |
| `Super+1..9` / `Alt+1..9` | view / move to tag |
| `Print` | region screenshot to clipboard |

## Notes

- Keyboard layout is ABNT2 (`br`/`abnt2`), set in `.config/mango/config.conf`.

## Packages

```sh
sudo pacman -S waybar foot rofi vim swaybg gammastep \
  pipewire wireplumber brightnessctl grim slurp wl-clipboard pavucontrol
```
