# Zsh and Oh My Zsh

| | |
|---|---|
| **Needs** | `zsh`, `git`, `curl`, internet. |

**What they are:** Zsh is the shell; Oh My Zsh manages its themes and plugins.
**Why here:** better completion than a default Bash setup, and easy theming.

## Current state
🟢 **Verified:** Zsh 5.9.2 is the login shell. Theme `powerlevel10k/powerlevel10k`; the only plugin is `git`.

## Install
🕘 **Recovered:** `zsh` was installed with pacman. A `~/.shell.pre-oh-my-zsh` file shows that the Oh My Zsh installer ran; the exact command was not recorded.

```bash
sudo pacman -S --needed zsh git curl
```

📘 **General:** the upstream installer. Download it and read it before running it.

```bash
curl -fsSLo omz-install.sh https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh
less omz-install.sh
sh omz-install.sh       # offers to make zsh your login shell
```

The installer replaces `~/.zshrc` and keeps your old one as `~/.zshrc.pre-oh-my-zsh`.

## Configuration
🟢 Active lines of `~/.zshrc`, comments added:

```zsh
# Show the prompt immediately (must stay near the top)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git)                           # git aliases such as gst, gco
source $ZSH/oh-my-zsh.sh
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
export PATH="$HOME/.local/bin:$PATH"    # user-installed tools
```

## Verify
```bash
echo $SHELL
zsh --version
```

## Common errors
| Problem | Fix |
|---|---|
| Still in Bash | `chsh -s /usr/bin/zsh`, then log out and in. |
| Broken `.zshrc` | Start `zsh -f` and fix the file. |

## Rollback
```bash
chsh -s /usr/bin/bash
```
`uninstall_oh_my_zsh` removes Oh My Zsh.
