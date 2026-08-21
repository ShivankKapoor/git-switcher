# git-switcher

A tiny shell function, `gsw`, that fuzzy-picks a local or remote git branch
with [fzf](https://github.com/junegunn/fzf) and switches to it.

## Requirements

- `git`
- [`fzf`](https://github.com/junegunn/fzf#installation)

## Install

```sh
git clone <this-repo> ~/.git-switcher
~/.git-switcher/install.sh
```

This appends a `source` line for `gsw.sh` to your `~/.zshrc` or `~/.bashrc`
(detected from `$SHELL`). Restart your shell, or `source` the rc file, to
pick it up.

Alternatively, just source `gsw.sh` yourself from wherever you manage your
shell config.

## Usage

```sh
gsw
```

Opens an fzf picker over local and remote branches (deduplicated, most
recently committed first, with a `git log` preview). Selecting one runs
`git switch <branch>`.
