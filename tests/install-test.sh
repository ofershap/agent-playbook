#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home"
mkdir -p "$HOME" "$tmp/project"
bash "$repo/install.sh" --dry-run > /dev/null
[ ! -e "$HOME/.cursor" ] && [ ! -e "$HOME/.claude" ]
bash "$repo/install.sh" > /dev/null
for target in cursor claude; do
  [ "$(find "$HOME/.$target/skills" -name SKILL.md | wc -l | tr -d ' ')" -eq 12 ]
  for src in "$repo"/skills/*/SKILL.md; do
    name="$(basename "$(dirname "$src")")"
    cmp "$src" "$HOME/.$target/skills/$name/SKILL.md"
  done
done
bash "$repo/install.sh" > "$tmp/repeat.log"
[ "$(grep -c '^UNCHANGED' "$tmp/repeat.log")" -eq 24 ]
# Simulate updating a managed older version.
managed="$HOME/.claude/skills/design/SKILL.md"
printf 'older managed version\n' > "$managed"
cksum < "$managed" > "$(dirname "$managed")/.agent-playbook-checksum"
bash "$repo/install.sh" --target claude --update > /dev/null
cmp "$repo/skills/design/SKILL.md" "$managed"
# Preserve modified managed skills, unmanaged skills and symlinks.
printf 'local edit\n' > "$managed"
mkdir -p "$tmp/project/.cursor/skills/design"
printf 'custom\n' > "$tmp/project/.cursor/skills/design/SKILL.md"
ln -s "$tmp/project/.cursor/skills/design" "$tmp/project/.cursor/skills/review"
bash "$repo/install.sh" --target claude --update > /dev/null
[ "$(cat "$managed")" = "local edit" ]
bash "$repo/install.sh" --project "$tmp/project" --target cursor --update > /dev/null
[ "$(cat "$tmp/project/.cursor/skills/design/SKILL.md")" = "custom" ]
[ -L "$tmp/project/.cursor/skills/review" ]
[ ! -e "$tmp/project/.claude" ]
[ -f "$tmp/project/.cursor/skills/investigate/SKILL.md" ]
if bash "$repo/install.sh" --target invalid > /dev/null 2>&1; then exit 1; fi
echo "All installer tests passed."
