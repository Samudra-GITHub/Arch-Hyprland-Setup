# Keybindings

| | |
|---|---|
| **What** | Keyboard and mouse shortcuts. |
| **Why** | Most of this desktop is driven from the keyboard. |
| **Needs** | Hyprland running with these config files. |

🟢 **Verified** from `dms/binds.lua` and `dms/binds-user.lua`. `Super` is the Windows key.

## Apps and shell
| Keys | Action |
|---|---|
| `Super+Return` | Kitty (user override) |
| `Super+T` | Ghostty |
| `Super+E` | Dolphin file manager |
| `Super+D` | Wofi launcher (user override) |
| `Super+Space` / `Alt+Space` | DMS launcher / launcher bar |
| `Super+V` | Clipboard history |
| `Super+X`, `Super+Shift+E` | Power menu |
| `Super+A` | Control center |
| `Super+M` / `Super+Y` | Media / wallpaper panel |
| `Super+,` | DMS settings |
| `Super+N` / `Super+Ctrl+N` | Notepad / notifications |
| `Super+Shift+/` | Show keybindings |
| `Super+L`, `Super+Alt+L` | Lock screen |
| `Ctrl+Alt+Delete`, `Ctrl+Alt+M` | Process list |
| `Super+Shift+N` | Expand notepad |
| `Super+Shift+C` | Color picker |
| `Super+Alt+N` / `Super+Alt+I` | Night mode / idle inhibit |
| `Print`, `Ctrl+Print`, `Alt+Print` | Screenshot: select, full, window |

## Windows
| Keys | Action |
|---|---|
| `Super+Q` | Close |
| `Super+F` / `Super+Shift+F` | Maximize / fullscreen |
| `Super+Shift+T` | Toggle floating |
| `Super+W` | Toggle group |
| `Super+arrows` or `H/J/K` | Move focus |
| `Super+Shift+arrows` or `H/J/K/L` | Move window |
| `Super+-` / `Super+=` | Resize width (add `Shift` for height) |
| `Super+Ctrl+F` | Maximize (set, not toggle) |
| `Super+Home` / `Super+End` | Focus first / last window |
| `Super+Shift+W` | Window rules panel |
| `Super+R`, `Super+[`, `Super+]` | Toggle split, preselect |
| `Super+left/right mouse` | Drag / resize |

`Super+L` is rebound to lock, so it no longer focuses right. Use `Super+Right`.

## Workspaces and monitors
| Keys | Action |
|---|---|
| `Super+1…9` | Go to workspace (add `Shift` to move window) |
| `Super+U` / `Super+I` | Next / previous workspace |
| `Super+Tab`, `Super+O` | Overview |
| `Super+S` / `Super+Shift+S` | Scratchpad: show / send window |
| `Super+Ctrl+Left/Right`, `Super+Ctrl+H/J/K/L` | Focus other monitor |
| `Super+Ctrl+Shift+arrows` or `H/J/K/L` | Move window to other monitor |
| `Super+Page_Down/Up`, `Super+mouse wheel` | Next / previous workspace |
| `Super+Ctrl+Down/Up`, `Super+Ctrl+U/I`, `Super+Ctrl+wheel` | Move window to next / previous workspace |
| `Super+Shift+U/I`, `Super+Shift+Page_Down/Up` | Same as above |
| `Super+Ctrl+S` | Move window to the current workspace (from the scratchpad) |
| `Super+Alt+R` | Rename workspace |
| `Super+P` / `Super+Shift+P` | Cycle display profile / screen off |

Volume, microphone, media and brightness keys also work.

## Known issue: duplicate bindings
🟢 `hyprctl binds` shows `Super+Space`, `Super+V`, `Super+X` and `Super+Q` registered **twice**, once by each file. See [troubleshooting](../07-troubleshooting/common-issues.md#shortcuts-registered-twice).

## Changing a binding
Unbind first, then bind, in `dms/binds-user.lua`:

```lua
hl.unbind("SUPER + D")
hl.bind("SUPER + D", hl.dsp.exec_cmd("wofi --show drun"))
```

Verify with `hyprctl binds`. Roll back by removing your two lines.
