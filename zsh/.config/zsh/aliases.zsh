# aliases.zsh — all your aliases
#
# Belongs here: any `alias x='...'`. Group them under a `# topic` heading.
# Not here: anything that needs arguments or logic (→ functions.zsh),
#   tool setup (→ tools.zsh).
# Note: the oh-my-zsh `git` plugin (enabled in .zshrc) also defines many
#   short git aliases (gst, gco, gp…) — run `alias | grep git` to see them.

# git
alias add='git add'
alias fetch='git fetch'
alias status='git status'
alias stash='git stash'
alias pop='git stash pop'
alias push='git push'
alias pull='git pull'
alias checkout='git checkout'
alias commit='git commit -m'
alias branch='git branch'
alias reset='git reset'
alias diff='git diff'

alias chd='checkout develop'

# git flow
# alias gfs='git flow feature start'
# alias gfp='git flow feature publish'
# alias gff='git flow feature finish'
# alias finish='git flow feature finish'
# alias ghs='git flow hotfix start'
# alias ghp='git flow hotfix publish'
# alias ghf='git flow hotfix finish'

# unused — kept for reference
# alias zsh='code ~/.zshrc'
# alias ohmyzsh='code ~/.oh-my-zsh'
# alias mongod="mongod --config /opt/homebrew/etc/mongod.conf --fork"
# alias rnclean='$SCRIPTS_DIR/rnclean.sh'
# alias zrnclean='z App && $SCRIPTS_DIR/rnclean.sh'
# alias starwars='nc towel.blinkenlights.nl 23'
