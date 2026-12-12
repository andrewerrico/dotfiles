# ~/.zshrc — interactive shell setup (oh-my-zsh, theme, plugins)
#
# Where does new stuff go? (first match wins)
#   1. Secret (API key, token) or this-Mac-only → ~/.zshrc.local (not in git)
#   2. A tool's init/setup line, or that tool's options/env vars
#                                               → ~/.config/zsh/tools.zsh
#   3. PATH change or general env var not tied to a tool → ~/.zprofile
#   4. An alias                                 → ~/.config/zsh/aliases.zsh
#   5. A function                               → ~/.config/zsh/functions.zsh
#
# Any *.zsh added to ~/.config/zsh loads automatically, so a group that
# grows large can move into its own file later.
#
# Keep this file to oh-my-zsh settings and the loaders at the bottom.

DEFAULT_USER=`whoami`   # agnoster theme hides user@host when it matches

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="agnoster"

# Display red dots whilst waiting for completion.
COMPLETION_WAITING_DOTS="true"

# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Add wisely, as too many plugins slow down shell startup.
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# Personal functions & aliases (tracked in dotfiles repo, stowed to ~/.config/zsh)
for f in "$HOME"/.config/zsh/*.zsh(N); do source "$f"; done

# Machine-specific settings & secrets — NOT tracked in git
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
