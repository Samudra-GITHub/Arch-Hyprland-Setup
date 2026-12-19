# Kitty

| | |
|---|---|
| **Needs** | A graphical session. |

**What it is:** a GPU-accelerated terminal. **Why here:** transparency, tabs and built-in symbol glyphs.

## Install
```bash
sudo pacman -S --needed kitty
```

## Configuration
🟢 **Verified:** the whole of `~/.config/kitty/kitty.conf` (version 0.51.1):

```conf
font_size 14               # text size in points
shell /usr/bin/zsh         # shell started in new windows
background_opacity 0.85    # 1.0 is fully opaque
```

`dank-theme.conf` and `dank-tabs.conf` exist in the same folder, but `kitty.conf` **does not include them**.

🧪 **Untested:** to use the DMS colors and tab style, add:

```conf
include dank-theme.conf
include dank-tabs.conf
```

## Verify
```bash
kitty --version
kitty --debug-config
```
Press `Ctrl+Shift+F5` to reload the config.

## Other terminal
Ghostty is also installed. `TERMINAL` is set to `ghostty`, so some apps may open it instead of Kitty.

## Common errors
| Problem | Fix |
|---|---|
| `missing or unsuitable terminal: xterm-kitty` over SSH | Use `kitten ssh host`. |

## Rollback
Delete the added lines and reload.
