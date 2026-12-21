# configs

Configs for my Fedora Linux setup: shell, prompt, terminal multiplexer, editor, Git and GitHub.

| Folder | Tool | Goes to |
| --- | --- | --- |
| `nushell/` | Nushell (login shell) | `~/.config/nushell/` |
| `bash/` | bash | `~/.bashrc`, `~/.bash_profile` |
| `starship.toml` | Starship prompt | `~/.config/starship.toml` |
| `atuin/` | Atuin shell history | `~/.config/atuin/` |
| `television/` | television fuzzy finder + channels | `~/.config/television/` |
| `tmux/` | tmux (prefix `C-a`, TPM plugins) | `~/.config/tmux/` |
| `nvim/` | Neovim (NvChad + lazy.nvim) | `~/.config/nvim/` |
| `git/` | Git, SSH commit signing via 1Password | `~/.gitconfig`, `~/.config/git/` |
| `gh/` | GitHub CLI | `~/.config/gh/config.yml` |
| `gh-dash/` | gh-dash | `~/.config/gh-dash/` |

## Setup

```bash
git clone https://github.com/durgeshityaar/configs ~/configs
cd ~/configs

mkdir -p ~/.config
for d in nushell atuin television tmux nvim gh-dash; do ln -sfn "$PWD/$d" ~/.config/$d; done
mkdir -p ~/.config/gh ~/.config/git
ln -sf "$PWD/gh/config.yml" ~/.config/gh/config.yml
ln -sf "$PWD/starship.toml" ~/.config/starship.toml
ln -sf "$PWD/bash/bashrc" ~/.bashrc
ln -sf "$PWD/bash/bash_profile" ~/.bash_profile
cp git/gitconfig ~/.gitconfig
cp git/ignore git/allowed_signers ~/.config/git/
```

Then:

- Set `user.email`, `signing.opAccount` and `user.signingkey` in `~/.gitconfig`, and put your signing public key in `~/.config/git/allowed_signers`.
- Install tmux plugins: `git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm`, then `prefix + I` in tmux.
- Generate the zoxide init for Nushell: `zoxide init nushell | save -f ~/.zoxide.nu`.
- Log in to GitHub: `gh auth login` (the token lives in `~/.config/gh/hosts.yml`, which is not tracked).

## Tools

Most CLI tools are installed with Homebrew:

```bash
brew install nushell starship atuin zoxide carapace television tmux neovim gh gh-dash lazygit git-delta fzf ripgrep fd eza
```
