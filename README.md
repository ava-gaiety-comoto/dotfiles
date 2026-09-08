# dotfiles
For Codespaces
https://docs.github.com/codespaces/setting-your-user-preferences/personalizing-github-codespaces-for-your-account#dotfiles

## Getting Started

[Create a new GitHub Codespace](https://revzilla.atlassian.net/wiki/spaces/TD/pages/5841321990/New+Devs+Setup+Task+List) _or_ use the below steps via the CLI locally assuming you have GitHub CLI installed and authenticated.

```bash
gh cs create
# > Comoto-Tech/dev-hub
# default branch is fine
```

Wait some time for your Codespace to initialize and run setup steps.

## Tips

- Instead of `cd` zoxide is installed, try `z` for fuzzy auto-matching.
- <kbd>Ctrl Z</kbd> works both directions now as a toggle, no more `fg` needed

## Neovim Tips

Neovim v12.x is installed. Further update any configs desired in `~/.config/nvim` or the `nvim` directory in this repository

Important keybindings follow...

### Basic

- <kbd>Spacebar</kbd> Leader

### Tabs (Buffers)

- <kbd>Tab</kbd> Next Tab
- <kbd>Shift Tab</kbd> Previous Tab
- <kbd>Leader Tab</kbd> Find Tab (fuzzy)
- <kbd>Leader w</kbd> Close

### Find Files

- <kbd>`</kbd> Toggle file tree
- <kbd>Leader f</kbd> Find File (fuzzy)
- <kbd>Leader /</kbd> Live Grep
- <kbd>Leader Shift Tab</kbd> Previously Opened Files

### Registers
- <kbd>Leader "</kbd> List Registers

### LSP

Follows Vim defaults https://vonheikemen.github.io/learn-nvim/feature/lsp-setup.html#lsp-defaults, including

- <kbd>CTRL [</kbd> Go To Definition
- <kbd>CTRL O</kbd> List all Symbols
