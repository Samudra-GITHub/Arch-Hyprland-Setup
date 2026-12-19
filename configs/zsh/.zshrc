# Instant prompt: keep this near the top. Code that needs keyboard input must go above it.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Oh My Zsh (install it first)
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git)
source $ZSH/oh-my-zsh.sh

# Prompt settings; regenerate with `p10k configure`
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# User-installed tools
export PATH="$HOME/.local/bin:$PATH"
