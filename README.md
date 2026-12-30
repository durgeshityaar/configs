# configs

Configs for my Fedora laptop and my MacBook. `install.sh` links them into place, so a change here is live on that laptop right away.

- **`common/`**: works on both
- **`linux/`**: only for Linux
- **`mac/`**: only for macOS

## What is where

| Tool | In this repo | Goes to |
| --- | --- | --- |
| Nushell | `common/shell/nushell/` | `~/.config/nushell/`, on macOS `~/Library/Application Support/nushell/` |
| Starship prompt | `common/shell/starship/` | `~/.config/starship.toml` |
| Atuin history | `common/shell/atuin/` | `~/.config/atuin/` |
| television | `common/shell/television/` | `~/.config/television/` |
| bash, starts Nushell | `linux/shell/bash/` | `~/.bashrc`, `~/.bash_profile` |
| zsh | `mac/shell/zsh/` | `~/.zshrc`, `~/.zprofile`, `~/.zshenv` (copied) |
| Ghostty | `common/terminal/ghostty/` | `~/.config/ghostty/` |
| Ghostty, one system | `linux/` or `mac/` `terminal/ghostty/os.conf` | read after the common config |
| tmux, prefix `C-a` | `common/tmux/` | `~/.config/tmux/` |
| tmux, one system | `linux/tmux/os.conf` | read after the common config |
| workmux | `common/tmux/workmux/` | `~/.config/workmux/` |
| Neovim, NvChad | `common/nvim/` | `~/.config/nvim/` |
| Git | `common/git/gitconfig`, `ignore`, `allowed_signers` | `~/.gitconfig`, `~/.config/git/` (copied) |
| GitHub CLI, gh-dash | `common/git/gh/`, `common/git/gh-dash/` | `~/.config/gh/config.yml`, `~/.config/gh-dash/` |
| Claude Code rules and keys | `common/claude/CLAUDE.md`, `keybindings.json` | `~/.claude/` (copied) |
| Claude Code skills and agents | `common/claude/`, `linux/claude/` | `~/.claude/skills/`, `~/.claude/agents/` |
| My scripts | `common/bin/`, `linux/bin/` | `~/.local/bin/` |

`mac/tmux/cal.sh` (next meeting in the tmux bar) is not switched on. It needs icalBuddy.

**Linked or copied?** Most files are linked. The ones marked "copied" get private values or differ per laptop, so they are only copied when missing. Later changes to them don't sync by themselves.

## Change something

1. Edit the file in this repo. Put it in `common/`, unless it has a path, key or command that only one system has.
2. Commit and push.
3. On the other laptop: `git pull`, then `./install.sh` in case a file was added or moved.

This repo is public: no tokens, private emails or work details.

## Set up a laptop

**1. Install the tools** with [Homebrew](https://brew.sh):

```bash
brew install nushell starship atuin zoxide carapace television tmux neovim tree-sitter-cli gh lazygit gitui tuicr git-delta fzf ripgrep fd eza workmux mise direnv glow kubectx btop
brew install chafa graphviz imagemagick                          # Linux, for draw
brew install bash coreutils gawk zsh-autosuggestions zsh-syntax-highlighting   # macOS
brew install --cask font-jetbrains-mono-nerd-font                # macOS
```

Neovim must be 0.12 or newer, or the Tree-sitter parsers can't be built. zsh on macOS also needs [Oh My Zsh](https://ohmyz.sh).

**2. Link the configs.** Keep the clone where it is afterwards, because the links point to it.

```bash
git clone https://github.com/durgeshityaar/configs ~/code/configs
cd ~/code/configs
./install.sh -n   # shows what would happen
./install.sh      # does it; safe to run again
```

Files in the way are moved to `~/.configs-backup`. It never replaces a copied file that exists, keeps skill links that point outside this repo, and skips the zsh files when `ZDOTDIR` is set.

**3. Finish each tool:**

- **Git:** set `user.email`, `signing.opAccount` and `user.signingkey` in `~/.gitconfig`, and put your signing public key in `~/.config/git/allowed_signers`.
- **GitHub:** `gh auth login`, then `gh extension install dlvhdr/gh-dash`. The token stays in `~/.config/gh/hosts.yml`, outside this repo.
- **Nushell:** `mkdir -p ~/.local/share/atuin && atuin init nu > ~/.local/share/atuin/init.nu` before the first start.
- **tmux:** `git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm`, then press `C-a` and `I` in tmux.
- **Neovim:** run `:Lazy restore`, `:TSInstallAll` and `:MasonInstallAll`.
- **workmux:** `workmux setup` adds its Claude Code status hooks and skills.

## Credits

`tech-lead`, `be-issue`, `fe-issue`, `infra-issue`, `explain-pr` and `draw` are my own skills. The others are from [mattpocock/skills](https://github.com/mattpocock/skills) (MIT). The subagent roles are inspired by [omerxx/dotfiles](https://github.com/omerxx/dotfiles), and Neovim starts from the [NvChad](https://nvchad.com) starter.
