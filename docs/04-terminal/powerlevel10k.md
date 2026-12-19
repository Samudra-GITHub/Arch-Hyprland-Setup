# Powerlevel10k

| | |
|---|---|
| **Why** | Shows context at a glance without slowing the shell. |
| **Needs** | Oh My Zsh and `git`. |

**What it is:** a fast, configurable Zsh prompt theme showing directory, Git state and command status.

> Upstream describes the project as having very limited support. Check its README before relying on new features.

## Install
🕘 **Recovered** from shell history:

```bash
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

Then set `ZSH_THEME="powerlevel10k/powerlevel10k"` in `~/.zshrc` and restart the shell.

## Configure
```bash
p10k configure
```
🟢 The current `~/.p10k.zsh` uses `nerdfont-v3` icons and `instant_prompt=verbose`.

## Fonts
🟢 No Nerd Font was found on the system. Kitty has built-in symbol support; other terminals may show boxes.

🧪 **Untested:**
```bash
sudo pacman -S ttf-meslo-nerd
```

## Verify
Open a new terminal. The prompt should appear with icons and Git status inside a repository.

## Common errors
| Problem | Fix |
|---|---|
| Boxes instead of icons | Install a Nerd Font and select it in the terminal. |
| Instant prompt warning | Move commands that print output above the instant prompt block. |

## Rollback
Set `ZSH_THEME="robbyrussell"` in `~/.zshrc`.
