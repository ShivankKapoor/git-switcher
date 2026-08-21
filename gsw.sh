# gsw - fuzzy pick a local or remote git branch (via fzf) and switch to it.
#
# Requirements: git, fzf. Works in zsh and bash.

gsw() {
  if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    echo "gsw: not a git repository" >&2
    return 1
  fi

  local branch
  branch=$(
    git branch -a --sort=-committerdate --no-color |
      grep -v ' -> ' |
      sed 's/^[* ] //; s#^remotes/[^/]*/##' |
      awk '!seen[$0]++' |
      fzf --height 40% --reverse \
          --preview 'git log --color=always --oneline --graph -20 {}'
  )

  [ -n "$branch" ] && git switch "$branch"
}
