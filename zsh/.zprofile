# ~/.zprofile — login shell: PATH and environment variables only
#
# Runs once per terminal tab (macOS terminals start login shells), before
# ~/.zshrc. Aliases, functions, and prompt stuff go in ~/.zshrc instead.
# Later PATH prepends win, so order matters.

# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/andrewerrico/.docker/bin"
# End of Docker Desktop section.

eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# Added by `rbenv init` on Tue Sep 15 21:55:44 EDT 2026
eval "$(rbenv init - --no-rehash zsh)"

# For Graphify — after brew so these take precedence over Homebrew
export PATH="$HOME/.local/bin:$PATH"
