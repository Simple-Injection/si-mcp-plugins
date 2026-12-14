#!/usr/bin/env bash
# Copies shared/ (skills, assets) into every plugin folder under plugins/.
# Plugin directories install only their own folder and reject symlinks, so the
# shared files are committed as real copies. Edit them in shared/, then run this.
#
#   scripts/sync-shared.sh          update the copies
#   scripts/sync-shared.sh --check  exit 1 if any copy differs from shared/
#
# Each platform takes only what it uses:
#   claude: skills/, plus shared/assets/icon.png as .claude-plugin/icon.png
#           (the Claude directory rejects unused images and wants the icon there)
#   openai: skills/ and assets/ (logo and composer icon)
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
check=false
[[ "${1:-}" == "--check" ]] && check=true

status=0

# sync <source> <target>: copy a file or directory, or in --check mode compare.
sync() {
  local src="$root/$1" dst="$root/$2"
  if $check; then
    if ! diff -r "$src" "$dst" >/dev/null 2>&1; then
      echo "out of sync: $2" >&2
      status=1
    fi
  else
    rm -rf "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -R "$src" "$dst"
  fi
}

claude=plugins/claude/simple-injection-dashboard
openai=plugins/openai/simple-injection-dashboard

sync shared/skills          "$claude/skills"
sync shared/assets/icon.png "$claude/.claude-plugin/icon.png"

sync shared/skills          "$openai/skills"
sync shared/assets          "$openai/assets"

# Files the Claude plugin must not ship.
if [[ -e "$root/$claude/assets" ]]; then
  if $check; then
    echo "unexpected: $claude/assets (Claude icon belongs in .claude-plugin/)" >&2
    status=1
  else
    rm -rf "${root:?}/$claude/assets"
  fi
fi

$check && [[ $status -eq 0 ]] && echo "shared files in sync"
exit $status
