# configs

Configs for my Fedora Linux setup, grouped by what they do.

```
shell/          shell, prompt and shell helpers
  nushell/        Nushell (login shell)
  bash/           bash
  starship/       Starship prompt
  atuin/          Atuin shell history
  television/     television fuzzy finder + channels
tmux/           terminal multiplexer (prefix C-a, TPM plugins)
  workmux/        workmux: git worktree + tmux window per agent
terminal/
  ghostty/        Ghostty terminal
nvim/           Neovim (NvChad + lazy.nvim)
git/            Git, SSH commit signing via 1Password
  gh/             GitHub CLI
  gh-dash/        gh-dash
claude/         Claude Code
  skills/         tech-lead, be-issue, fe-issue, infra-issue, explain-pr, draw (mine) and skills from mattpocock/skills (MIT)
  agents/         subagents, roles inspired by omerxx/dotfiles
  CLAUDE.md       my rules for every project
  keybindings.json
bin/            my own scripts (tickets picker, epic overview, review agent, pictures beside the chat, git signing unlock)
```

| Path in repo | Goes to |
| --- | --- |
| `shell/nushell/` | `~/.config/nushell/` |
| `shell/bash/bashrc`, `bash_profile` | `~/.bashrc`, `~/.bash_profile` |
| `shell/starship/starship.toml` | `~/.config/starship.toml` |
| `shell/atuin/` | `~/.config/atuin/` |
| `shell/television/` | `~/.config/television/` |
| `tmux/` | `~/.config/tmux/` |
| `tmux/workmux/` | `~/.config/workmux/` |
| `terminal/ghostty/` | `~/.config/ghostty/` |
| `nvim/` | `~/.config/nvim/` |
| `git/gitconfig` | `~/.gitconfig` |
| `git/ignore`, `git/allowed_signers` | `~/.config/git/` |
| `git/gh/config.yml` | `~/.config/gh/config.yml` |
| `git/gh-dash/` | `~/.config/gh-dash/` |
| `claude/skills/*` | `~/.claude/skills/` |
| `claude/agents/` | `~/.claude/agents/` |
| `claude/CLAUDE.md`, `keybindings.json` | `~/.claude/` |
| `bin/` scripts | `~/.local/bin/` |

## Setup

```bash
git clone https://github.com/durgeshityaar/configs ~/configs
cd ~/configs
mkdir -p ~/.config/gh ~/.config/git ~/.local/bin ~/.claude/skills

for d in nushell atuin television; do ln -sfn "$PWD/shell/$d" ~/.config/$d; done
ln -sf "$PWD/shell/starship/starship.toml" ~/.config/starship.toml
ln -sf "$PWD/shell/bash/bashrc" ~/.bashrc
ln -sf "$PWD/shell/bash/bash_profile" ~/.bash_profile

ln -sfn "$PWD/tmux" ~/.config/tmux
ln -sfn "$PWD/tmux/workmux" ~/.config/workmux
ln -sfn "$PWD/nvim" ~/.config/nvim
ln -sfn "$PWD/terminal/ghostty" ~/.config/ghostty

ln -sfn "$PWD/git/gh-dash" ~/.config/gh-dash
ln -sf "$PWD/git/gh/config.yml" ~/.config/gh/config.yml
for s in claude/skills/*; do ln -sfn "$PWD/$s" ~/.claude/skills/$(basename "$s"); done
ln -sfn "$PWD/claude/agents" ~/.claude/agents
cp -n claude/CLAUDE.md claude/keybindings.json ~/.claude/
for s in tickets epic-strip review-agent draw git-signing-unlock; do ln -sf "$PWD/bin/$s" ~/.local/bin/$s; done
cp git/gitconfig ~/.gitconfig
cp git/ignore git/allowed_signers ~/.config/git/
```

Then:

- Set `user.email`, `signing.opAccount` and `user.signingkey` in `~/.gitconfig`, and put your signing public key in `~/.config/git/allowed_signers`.
- Install tmux plugins: `git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm`, then `prefix + I` in tmux.
- Generate the zoxide init for Nushell: `zoxide init nushell | save -f ~/.zoxide.nu`.
- Install workmux's Claude Code status hooks and skills: `workmux setup`.
- Log in to GitHub: `gh auth login` (the token lives in `~/.config/gh/hosts.yml`, which is not tracked).

## Tools

Most CLI tools are installed with Homebrew:

```bash
brew install nushell starship atuin zoxide carapace television tmux neovim gh gh-dash lazygit git-delta fzf ripgrep fd eza workmux mise direnv chafa graphviz imagemagick glow kubectx
```
