#!/usr/bin/env bash
# Installs gsw by adding a source line to your shell rc file.
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
script_path="$repo_dir/gsw.sh"

case "${SHELL:-}" in
  */zsh) rc_file="$HOME/.zshrc" ;;
  */bash) rc_file="$HOME/.bashrc" ;;
  *)
    echo "Unrecognized \$SHELL ($SHELL). Add this line to your shell rc manually:" >&2
    echo "  source \"$script_path\"" >&2
    exit 1
    ;;
esac

marker="source \"$script_path\""

if grep -qF "$marker" "$rc_file" 2>/dev/null; then
  echo "gsw is already installed in $rc_file"
else
  {
    echo ""
    echo "# git-switcher"
    echo "$marker"
  } >> "$rc_file"
  echo "Added gsw to $rc_file. Run 'source $rc_file' or open a new shell to use it."
fi

if ! command -v fzf >/dev/null 2>&1; then
  echo "Note: fzf is not installed. gsw requires it — see https://github.com/junegunn/fzf#installation" >&2
fi
