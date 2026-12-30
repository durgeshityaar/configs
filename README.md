# configs

Configs for my Fedora laptop and my MacBook.

| Folder | What is in it |
| --- | --- |
| `common/` | works on both |
| `linux/` | only for Linux |
| `mac/` | only for macOS |

```
common/
  shell/          Nushell, Starship prompt, Atuin history, television
  terminal/       Ghostty
  tmux/           tmux (prefix C-a, TPM plugins) and workmux
  nvim/           Neovim (NvChad + lazy.nvim)
  git/            Git, SSH commit signing via 1Password, GitHub CLI, gh-dash
  claude/         Claude Code: my rules, keys, subagents and skills
                  (tech-lead, be-issue, fe-issue, infra-issue, explain-pr are mine, the others are from mattpocock/skills, MIT;
                  the roles of the subagents are inspired by omerxx/dotfiles)
  bin/            my scripts: tickets picker, epic overview, review agent, git signing unlock
linux/
  shell/bash/     bash, starts Nushell
  terminal/       Ghostty: starts Nushell from Homebrew
  tmux/           tmux: pictures and their key
  bin/            draw (pictures in a chat), tmux-battery
  claude/         the draw skill
mac/
  shell/zsh/      zsh, from September 2026
  terminal/       Ghostty: cmd keys, window look, drop-down terminal
  tmux/           cal.sh: next meeting for the tmux bar, needs icalBuddy, not switched on
```

**Where does a new setting go?** In `common/`, unless it has a path, key or command that only one system has. Ghostty and tmux read `common/` first and then `os.conf` of this system.

## Setup

```bash
git clone https://github.com/durgeshityaar/configs ~/code/configs
cd ~/code/configs
./install.sh -n   # shows what would happen
./install.sh      # links everything; files in the way go to ~/.configs-backup
```

It never replaces an existing `~/.gitconfig`, `~/.claude/CLAUDE.md` or, on macOS, `~/.zshrc`.

Then:

- Set `user.email`, `signing.opAccount` and `user.signingkey` in `~/.gitconfig`, and put your signing public key in `~/.config/git/allowed_signers`.
- Install tmux plugins: `git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm`, then `prefix + I` in tmux.
- macOS: the scripts need a newer bash and the GNU tools: `brew install bash coreutils`. Not tested there yet.
- Generate the zoxide init for Nushell: `zoxide init nushell | save -f ~/.zoxide.nu`.
- Install workmux's Claude Code status hooks and skills: `workmux setup`.
- Log in to GitHub: `gh auth login` (the token lives in `~/.config/gh/hosts.yml`, which is not tracked).

## Tools

Most CLI tools are installed with Homebrew:

```bash
brew install nushell starship atuin zoxide carapace television tmux neovim gh gh-dash lazygit git-delta fzf ripgrep fd eza workmux mise direnv chafa graphviz imagemagick glow kubectx
```
