# Development tools

| | |
|---|---|
| **Why** | Needed to version, build and publish code. |
| **What** | Source control, compilers and AI coding tools. |
| **Needs** | `sudo`, internet, `yay` for AUR packages, a GitHub account. |

## Git and GitHub
🕘 **Recovered**
```bash
sudo pacman -S --needed git github-cli
yay -S github-desktop-bin     # AUR
```
📘 **General:** first-time setup. Use GitHub's no-reply address if you want your email kept private.
```bash
gh auth login
git config --global user.name  "Your Name"
git config --global user.email "you@users.noreply.github.com"
gh auth status
```

Rollback: `gh auth logout`. Never commit `~/.config/gh/`.

## Claude Code
🕘 **Recovered:** installed with the vendor script. Read a script before piping it to a shell.
```bash
curl -fsSL https://claude.ai/install.sh | bash
```
Verify with `claude --version`.

## Build tools
🟢 `base-devel gcc make cmake ninja` are installed.
```bash
gcc --version && cmake --version
```

## Common errors
| Problem | Fix |
|---|---|
| `git push` asks for a password | Run `gh auth setup-git`. |

## Antigravity IDE
Google's AI code editor. It is **not** managed by pacman, so updates are manual.

**Prerequisites:** the Linux x64 archive from <https://antigravity.google/download>. The page lists no checksum or signature.

🕘 **Recovered** from shell history (IDE version 2.10.0):

```bash
cd ~/Downloads
mkdir -p antigravity-extract
tar -xzf "Antigravity IDE.tar.gz" -C antigravity-extract
sudo mkdir -p /opt/antigravity
sudo cp -a "$HOME/Downloads/antigravity-extract/Antigravity IDE/." /opt/antigravity/
/opt/antigravity/antigravity-ide
```

No desktop entry or `PATH` link was found, so it is started by its full path.

🧪 **Untested:** `cp -a` preserves the ownership of the extracted files. Give a system-wide install to root:
```bash
sudo chown -R root:root /opt/antigravity
```

**Verify:** the editor opens and its About box shows the version.

**Common errors:** if it fails to start, run the command in a terminal and read the message.

**Rollback:** `sudo rm -rf /opt/antigravity`. Check the path carefully. Settings in your home folder remain.

## Antigravity CLI (`agy`)
🟢 Version 1.6.1 is at `~/.gemini/bin/agy`, which was not on `PATH` when checked. How it was installed is **not recorded**.

📘 The download page offers this script. Read it before running it.
```bash
curl -fsSL https://antigravity.google/cli/install.sh -o agy-install.sh
less agy-install.sh
bash agy-install.sh
```
**Verify:** `~/.gemini/bin/agy --version`

Never publish `~/.gemini` or `~/.config/Antigravity IDE`: they can hold sign-in data.
