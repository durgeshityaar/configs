#!/usr/bin/env bash
# Links the configs from common/ and from linux/ or mac/, whichever this computer is.
# Anything already in the way is moved to a backup folder first. Safe to run again.
#   ./install.sh        do it
#   ./install.sh -n     only show what would happen
set -euo pipefail
cd "$(dirname "$0")"; repo=$PWD
case "$(uname -s)" in Linux) os=linux ;; Darwin) os=mac ;; *) echo "Only for Linux and macOS." >&2; exit 1 ;; esac
dry=""; [ "${1:-}" != -n ] || dry=1
backup="$HOME/.configs-backup/$(date +%Y%m%d-%H%M%S)"

aside() { # moves what is there to the backup folder; an old link is only removed
  if [ -L "$1" ]; then rm "$1"; return; fi
  [ -e "$1" ] || return 0
  mkdir -p "$backup/$(dirname "${1#"$HOME"/}")"; mv "$1" "$backup/${1#"$HOME"/}"
}
link() { # path in the repo, where it goes
  local from="$repo/$1" to=$2
  [ -e "$from" ] || return 0
  [ "$(readlink "$to" 2>/dev/null)" != "$from" ] || return 0
  if [ -e "$to" ] && [ ! -L "$to" ]; then echo "backup  $to"; fi
  echo "link    $to -> $1"
  [ -z "$dry" ] || return 0
  mkdir -p "$(dirname "$to")"; aside "$to"; ln -s "$from" "$to"
}
copy() { # for files that get private values: never replaces one that exists
  [ ! -e "$2" ] || return 0
  echo "copy    $2"
  [ -z "$dry" ] || return 0
  mkdir -p "$(dirname "$2")"; cp "$1" "$2"
}

c=$HOME/.config
link common/shell/atuin "$c/atuin"
link common/shell/television "$c/television"
link common/shell/starship/starship.toml "$c/starship.toml"
link common/tmux "$c/tmux"
link common/tmux/workmux "$c/workmux"
link common/nvim "$c/nvim"
link common/terminal/ghostty "$c/ghostty"
link common/git/gh-dash "$c/gh-dash"
link common/git/gh/config.yml "$c/gh/config.yml"
link common/claude/agents "$HOME/.claude/agents"
for f in "$os"/tmux/os.conf "$os"/terminal/ghostty/os.conf; do link "$f" "$repo/common/${f#*/}"; done
for d in common "$os"; do
  for s in "$d"/claude/skills/*/; do
    s=${s%/}; to="$HOME/.claude/skills/${s##*/}"
    if [ -L "$to" ] && [[ "$(readlink "$to")" != "$repo"/* ]]; then echo "keep    $to"; continue; fi # from another skill installer
    link "$s" "$to"
  done
  for s in "$d"/bin/*; do link "$s" "$HOME/.local/bin/${s##*/}"; done
done

if [ "$os" = linux ]; then
  link common/shell/nushell "$c/nushell"
  link linux/shell/bash/bashrc "$HOME/.bashrc"
  link linux/shell/bash/bash_profile "$HOME/.bash_profile"
else
  link common/shell/nushell "$HOME/Library/Application Support/nushell"
  [ -n "${ZDOTDIR:-}" ] || for f in zshrc zprofile zshenv; do copy "mac/shell/zsh/$f" "$HOME/.$f"; done
fi

copy common/git/gitconfig "$HOME/.gitconfig"
copy common/git/ignore "$c/git/ignore"
copy common/git/allowed_signers "$c/git/allowed_signers"
copy common/claude/CLAUDE.md "$HOME/.claude/CLAUDE.md"
copy common/claude/keybindings.json "$HOME/.claude/keybindings.json"
[ ! -d "$backup" ] || echo "Your old files are in $backup"
