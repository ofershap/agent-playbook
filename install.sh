#!/usr/bin/env bash
set -euo pipefail
usage() {
  cat <<'HELP'
Usage: bash install.sh [--target cursor|claude|both] [--project PATH] [--auto] [--dry-run] [--update]
Installs /enrich for Cursor and/or Claude Code. --auto also installs adaptive rules.
Personal Cursor auto mode requires copying rules/auto.md into Cursor User Rules.
Existing custom or edited files are preserved; --update refreshes managed copies only.
HELP
}
target=both
project=""
dry=0
update=0
auto=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --target) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; target="$2"; shift 2 ;;
    --project) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; project="$2"; shift 2 ;;
    --dry-run) dry=1; shift ;;
    --update) update=1; shift ;;
    --auto) auto=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done
case "$target" in cursor|claude|both) ;; *) usage >&2; exit 2 ;; esac
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
if [ -n "$project" ]; then
  [ -d "$project" ] || { echo "Project directory does not exist" >&2; exit 2; }
  root="$(cd "$project" && pwd -P)"
  claude="$root/.claude"
else
  : "${HOME:?HOME is required}"
  root="$HOME"
  claude="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
fi
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
{ printf '%s\n' '---' 'alwaysApply: true' '---' ''; cat "$repo/rules/auto.md"; } > "$tmp/auto.mdc"
fingerprint() { cksum < "$1"; }
install_file() {
  local src="$1" dest="$2" marker="$3" dir
  dir="$(dirname "$dest")"
  if [ -L "$dest" ] || [ -L "$marker" ] || [ -L "$dir" ] || { [ -e "$dir" ] && [ ! -d "$dir" ]; }; then
    printf 'SKIP conflict: %s\n' "$dest"; return
  fi
  if [ -e "$dest" ]; then
    if [ ! -f "$dest" ]; then printf 'SKIP conflict: %s\n' "$dest"; return; fi
    if cmp -s "$src" "$dest"; then
      if [ ! -e "$marker" ]; then
        printf 'ADOPT identical: %s\n' "$dest"
        if [ "$dry" -eq 0 ]; then fingerprint "$dest" > "$marker"; fi
      else
        printf 'UNCHANGED %s\n' "$dest"
      fi
      return
    fi
    if [ "$update" -ne 1 ] || [ ! -f "$marker" ]; then printf 'SKIP existing: %s\n' "$dest"; return; fi
    if [ "$(cat "$marker")" != "$(fingerprint "$dest")" ]; then
      printf 'SKIP locally modified: %s\n' "$dest"; return
    fi
    printf 'UPDATE %s\n' "$dest"
  else
    if [ -e "$marker" ]; then printf 'SKIP conflict: %s\n' "$marker"; return; fi
    printf 'INSTALL %s\n' "$dest"
  fi
  if [ "$dry" -eq 0 ]; then
    mkdir -p "$dir"
    cp "$src" "$dest"
    fingerprint "$dest" > "$marker"
  fi
}
install_skill() {
  local dir="$1/skills/enrich"
  install_file "$repo/skills/enrich/SKILL.md" "$dir/SKILL.md" "$dir/.agent-playbook-checksum"
}
if [ "$target" = cursor ] || [ "$target" = both ]; then
  install_skill "$root/.cursor"
  if [ "$auto" -eq 1 ]; then
    if [ -n "$project" ]; then
      install_file "$tmp/auto.mdc" "$root/.cursor/rules/agent-playbook.mdc" "$root/.cursor/rules/.agent-playbook-checksum"
    else
      printf 'Cursor global auto mode: copy %s into Cursor Settings > Rules > User Rules. No settings changed.\n' "$repo/rules/auto.md"
    fi
  fi
fi
if [ "$target" = claude ] || [ "$target" = both ]; then
  install_skill "$claude"
  if [ "$auto" -eq 1 ]; then
    install_file "$repo/rules/auto.md" "$claude/rules/agent-playbook.md" "$claude/rules/.agent-playbook-checksum"
  fi
fi
if [ "$dry" -eq 1 ]; then echo "Dry run: no destination files written."; else echo "Done. Restart the agent session. Use /enrich for preview or just write normally in auto mode."; fi
