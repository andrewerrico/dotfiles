# dotfiles

My macOS shell and git config, managed with [GNU Stow](https://www.gnu.org/software/stow/).

Each top-level folder is a Stow **package** whose contents mirror `~`. `stow <package>`
symlinks those files into your home directory, so editing `~/.zshrc` edits the file in
this repo.

```
dotfiles/
├── .stowrc            # Stow defaults: target ~, link files not folders, ignore .DS_Store
├── Brewfile           # Homebrew formulas + apps (`brew bundle`)
├── git/
│   ├── .gitconfig         → ~/.gitconfig
│   └── .gitignore_global  → ~/.gitignore_global
└── zsh/
    ├── .zprofile          → ~/.zprofile    PATH + env vars (login shell)
    ├── .zshrc             → ~/.zshrc       oh-my-zsh, theme, plugins, loaders
    └── .config/zsh/       → ~/.config/zsh/
        ├── tools.zsh      tool setup: nvm, fzf, zoxide
        ├── aliases.zsh    all aliases
        └── functions.zsh  all functions
```

## Setting up a new Mac

```sh
# 1. Homebrew — https://brew.sh — then clone and install everything
git clone https://github.com/andrewerrico/dotfiles.git ~/Repos/dotfiles
cd ~/Repos/dotfiles
brew bundle

# 2. Things brew doesn't install
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
git clone https://github.com/zsh-users/zsh-autosuggestions     ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
# nvm: https://github.com/nvm-sh/nvm#installing-and-updating

# 3. Link the config (move any existing ~/.zshrc etc. aside first — stow won't overwrite)
stow zsh git
```

Preview what Stow will do with `stow -n -v <package>`; remove links with `stow -D <package>`.

## Where does new stuff go?

First match wins:

1. Secret (API key, token) or this-Mac-only → `~/.zshrc.local` (not in git)
2. A tool's init/setup line, or that tool's options/env vars → `~/.config/zsh/tools.zsh`
3. PATH change or general env var not tied to a tool → `~/.zprofile`
4. An alias → `~/.config/zsh/aliases.zsh`
5. A function → `~/.config/zsh/functions.zsh`

Any new `*.zsh` file in `~/.config/zsh/` loads automatically.

## Machine-specific files (not in this repo)

| File | Loaded by | For |
|---|---|---|
| `~/.zshrc.local` | end of `.zshrc` | secrets, tokens, per-machine env vars |
| `~/.gitconfig.local` | end of `.gitconfig` | per-machine git settings (e.g. a work email) |

Both are optional and skipped if missing.

## Keeping it up to date

- **Config:** edit the files in place (they're symlinks), then commit.
- **Brewfile:** after installing or removing something, either edit `Brewfile` by hand, or
  regenerate it with `brew bundle dump --force --describe` (this rewrites the whole file —
  restore the header comment with `git diff` before committing).
- **Don't check out other branches/commits to browse history** — the repo *is* your live
  config. Use `git show <commit>:<path>` instead.
