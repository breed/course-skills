#!/usr/bin/env bash
# Install the course skills into ~/.claude/skills/ so they're available in every
# project, not just this one.
#
# Symlinks by default — edit a skill here and the change is live everywhere.
#   ./install.sh            symlink (default)
#   ./install.sh --copy     copy instead, for machines where you don't want the link
#   ./install.sh --force    replace whatever is already there
#   ./install.sh --uninstall
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/skills"
DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

MODE=symlink
FORCE=0
UNINSTALL=0
for arg in "$@"; do
  case "$arg" in
    --copy)      MODE=copy ;;
    --force)     FORCE=1 ;;
    --uninstall) UNINSTALL=1 ;;
    -h|--help)   sed -n '2,10p' "$0" | sed 's/^# \?//'; exit 0 ;;
    *) echo "unknown option: $arg" >&2; exit 2 ;;
  esac
done

[ -d "$SRC" ] || { echo "no skills/ directory at $SRC" >&2; exit 1; }
mkdir -p "$DEST"

names=()
for skill_dir in "$SRC"/*/; do
  [ -f "${skill_dir}SKILL.md" ] || continue
  name="$(basename "$skill_dir")"
  target="$DEST/$name"
  names+=("/$name")

  if [ "$UNINSTALL" = 1 ]; then
    if [ -L "$target" ]; then
      rm "$target"; echo "removed symlink  $name"
    elif [ -d "$target" ]; then
      echo "skipped $name — real directory, not a symlink. Remove it by hand if you meant to."
    fi
    continue
  fi

  if [ -e "$target" ] || [ -L "$target" ]; then
    if [ "$FORCE" = 1 ]; then
      rm -rf "$target"
    elif [ -L "$target" ] && [ "$(readlink "$target")" = "${skill_dir%/}" ]; then
      echo "ok               $name (already linked)"
      continue
    else
      echo "EXISTS           $name — left alone. Re-run with --force to replace it." >&2
      continue
    fi
  fi

  if [ "$MODE" = symlink ]; then
    ln -s "${skill_dir%/}" "$target"
    echo "linked           $name"
  else
    cp -R "${skill_dir%/}" "$target"
    echo "copied           $name"
  fi
done

if [ "$UNINSTALL" = 1 ]; then
  echo; echo "Uninstalled from $DEST"
else
  echo
  echo "Installed to $DEST"
  echo "Start a new Claude Code session, then: ${names[*]}"
fi
