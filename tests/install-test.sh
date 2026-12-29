#!/usr/bin/env bash
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
export HOME="$tmp/home"
unset CLAUDE_CONFIG_DIR
mkdir -p "$HOME" "$tmp/project" "$tmp/other"
bash "$repo/install.sh" --auto --dry-run > /dev/null
[ ! -e "$HOME/.cursor" ] && [ ! -e "$HOME/.claude" ]
bash "$repo/install.sh" > /dev/null
for target in cursor claude; do
  [ "$(find "$HOME/.$target/skills" -name SKILL.md | wc -l | tr -d ' ')" -eq 1 ]
  cmp "$repo/skills/enrich/SKILL.md" "$HOME/.$target/skills/enrich/SKILL.md"
  [ ! -e "$HOME/.$target/rules" ]
done
bash "$repo/install.sh" --auto > "$tmp/global.log"
grep -q 'Cursor global auto mode' "$tmp/global.log"
[ ! -e "$HOME/.cursor/rules" ]
cmp "$repo/rules/auto.md" "$HOME/.claude/rules/agent-playbook.md"
bash "$repo/install.sh" --project "$tmp/project" --auto > /dev/null
cmp "$repo/rules/auto.md" "$tmp/project/.claude/rules/agent-playbook.md"
grep -q '^alwaysApply: true$' "$tmp/project/.cursor/rules/agent-playbook.mdc"
tail -n +5 "$tmp/project/.cursor/rules/agent-playbook.mdc" | cmp - "$repo/rules/auto.md"
bash "$repo/install.sh" --project "$tmp/project" --auto > "$tmp/repeat.log"
[ "$(grep -c '^UNCHANGED' "$tmp/repeat.log")" -eq 4 ]
managed="$HOME/.claude/skills/enrich/SKILL.md"
printf 'older managed version\n' > "$managed"
cksum < "$managed" > "$(dirname "$managed")/.agent-playbook-checksum"
bash "$repo/install.sh" --target claude --update > /dev/null
cmp "$repo/skills/enrich/SKILL.md" "$managed"
printf 'local edit\n' > "$managed"
printf 'custom rule\n' > "$HOME/.claude/rules/agent-playbook.md"
bash "$repo/install.sh" --target claude --auto --update > /dev/null
[ "$(cat "$managed")" = "local edit" ]
[ "$(cat "$HOME/.claude/rules/agent-playbook.md")" = "custom rule" ]
mkdir -p "$tmp/other/.cursor/skills"
ln -s "$tmp/project/.cursor/skills/enrich" "$tmp/other/.cursor/skills/enrich"
bash "$repo/install.sh" --project "$tmp/other" --target cursor --update > /dev/null
[ -L "$tmp/other/.cursor/skills/enrich" ]
[ ! -e "$tmp/other/.claude" ]
# Adopt an identical unmanaged file, but do not alter it or claim it on dry run.
adopt="$tmp/adopt"
mkdir -p "$adopt/.claude/skills/enrich" "$adopt/.claude/rules"
cp "$repo/skills/enrich/SKILL.md" "$adopt/.claude/skills/enrich/SKILL.md"
cp "$repo/rules/auto.md" "$adopt/.claude/rules/agent-playbook.md"
skill_marker="$adopt/.claude/skills/enrich/.agent-playbook-checksum"
rule_marker="$adopt/.claude/rules/.agent-playbook-checksum"
bash "$repo/install.sh" --project "$adopt" --target claude --auto --dry-run > "$tmp/adopt-dry.log"
[ "$(grep -c '^ADOPT identical' "$tmp/adopt-dry.log")" -eq 2 ]
[ ! -e "$skill_marker" ] && [ ! -e "$rule_marker" ]
bash "$repo/install.sh" --project "$adopt" --target claude --auto > "$tmp/adopt.log"
[ "$(grep -c '^ADOPT identical' "$tmp/adopt.log")" -eq 2 ]
[ "$(cat "$skill_marker")" = "$(cksum < "$adopt/.claude/skills/enrich/SKILL.md")" ]
[ "$(cat "$rule_marker")" = "$(cksum < "$adopt/.claude/rules/agent-playbook.md")" ]
# Unmanaged, different contents stay unmanaged.
mkdir -p "$tmp/custom/.claude/skills/enrich"
printf 'custom skill\n' > "$tmp/custom/.claude/skills/enrich/SKILL.md"
bash "$repo/install.sh" --project "$tmp/custom" --target claude --update > /dev/null
[ ! -e "$tmp/custom/.claude/skills/enrich/.agent-playbook-checksum" ]
[ "$(cat "$tmp/custom/.claude/skills/enrich/SKILL.md")" = "custom skill" ]
if bash "$repo/install.sh" --target invalid > /dev/null 2>&1; then exit 1; fi
echo "All installer tests passed."
