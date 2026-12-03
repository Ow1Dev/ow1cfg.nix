#!/usr/bin/env bash

usage() {
    cat <<EOF
Usage: $(basename "$0") <command> [arguments]

Manage Git worktrees.

Commands:
  new <branch>    Create a new worktree with a new branch
  ls|list         List all worktrees
  remove          Remove a worktree
  prune           Remove unused worktrees
  help            Show this help message

Options:
  -h, --help      Show this help message

Examples:
  $(basename "$0") new feature-login
  $(basename "$0") ls
EOF
}

new-worktree() {
    local branch="$1"

    if [[ -z "$branch" ]]; then
        echo "Error: Branch name is required." >&2
        usage
        return 1
    fi

    echo "Creating a new branch: $branch"
    git worktree add -b "$branch" "./$branch"
}

case "$1" in
  new)
		shift
		new-worktree "$@"
		;;
  ls|list)
	  git worktree list
		;;
  remove)
	  git worktree remove "$2"
		;;
  prune)
	  git worktree prune
		;;
  help|-h|--help|"")
		usage
		;;
	*)
		echo "Error: Unknown command '$1'" >&2
		usage
		exit 1
		;;
esac
