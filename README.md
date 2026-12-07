# dotfiles

Arch Linux dotfiles managed with a bare git repository.

## Setup on a new machine

```
# Clone the bare repo
git clone --bare https://github.com/AppleFritterz/dotfiles.git $HOME/.dotfiles

# Set the alias
alias dotfiles='git --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Check out the files
dotfiles checkout

# Hide untracked files
dotfiles config status.showUntrackedFiles no

# Reload shell
source ~/.bashrc
```

## Dependencies

- `delta` - required for gitconfig diff pager (`pacman -S git-delta`)
