# tools.zsh — setup for command-line tools
#
# Belongs here: a tool's init/hook line (`eval "$(x init zsh)"`,
#   `source <(x --zsh)`), plus that tool's options/env vars.
# Not here: plain PATH exports (→ ~/.zprofile), aliases/functions you
#   wrote (→ aliases.zsh / functions.zsh).

# nvm — Node version manager
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# zoxide — preview options for `zi` (interactive jump)
export _ZO_FZF_OPTS="--preview 'eza --tree --level=2 --color=always --icons=always {2..}' --preview-window=right:50%"

# fzf — set up keybindings (Ctrl+T for files, Ctrl+R for history, Alt+C for cd)
source <(fzf --zsh)

# Combined preview: eza tree for directories, bat syntax highlighting for files
export FZF_CTRL_T_OPTS="--preview 'if [ -d {} ]; then eza --tree --level=2 --color=always --icons=always {}; else bat --style=numbers --color=always --line-range :500 {}; fi' --preview-window=right:60%"

# zoxide — smarter cd (`z`, `zi`)
eval "$(zoxide init zsh)"
