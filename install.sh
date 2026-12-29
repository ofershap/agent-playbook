#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'HELP'
Usage: bash install.sh [--target cursor|claude|both] [--project PATH] [--dry-run] [--update]
Installs Agent Playbook skills. Existing or locally changed skills are preserved.
Default: personal installation for both tools.
HELP
}
target=both
project=""
dry=0
update=0
while [ "$#" -gt 0 ]; do
  case "$1" in
    --target) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; target="$2"; shift 2 ;;
    --project) [ "$#" -ge 2 ] || { usage >&2; exit 2; }; project="$2"; shift 2 ;;
    --dry-run) dry=1; shift ;;
    --update) update=1; shift ;;
    -h|--help) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
done
case "$target" in cursor|claude|both) ;; *) usage >&2; exit 2 ;; esac
source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/skills"
[ -d "$source_dir" ] || { echo "Missing skills directory" >&2; exit 1; }
if [ -n "$project" ]; then
  [ -d "$project" ] || { echo "Project directory does not exist" >&2; exit 2; }
  root="$(cd "$project" && pwd -P)"
else
  : "${HOME:?HOME is required}"
  root="$HOME"
fi
fingerprint() { cksum < "$1"; }
install_to() {
  local base="$1" src name dest marker expected actual
  if [ "$dry" -eq 0 ]; then mkdir -p "$base"; fi
  for src in "$source_dir"/*/SKILL.md; do
    [ -f "$src" ] || { echo "Missing SKILL.md files" >&2; exit 1; }
    name="$(basename "$(dirname "$src")")"
    dest="$base/$name"
    marker="$dest/.agent-playbook-checksum"
    if [ -e "$dest" ] || [ -L "$dest" ]; then
      if [ -L "$dest" ] || [ ! -d "$dest" ] || [ ! -f "$dest/SKILL.md" ] || [ -L "$dest/SKILL.md" ]; then
        printf 'SKIP conflict: %s\n' "$dest"; continue
      fi
      if cmp -s "$src" "$dest/SKILL.md"; then
        printf 'UNCHANGED %s\n' "$dest"; continue
      fi
      if [ "$update" -ne 1 ] || [ ! -f "$marker" ] || [ -L "$marker" ]; then
        printf 'SKIP existing: %s\n' "$dest"; continue
      fi
      expected="$(cat "$marker")"
      actual="$(fingerprint "$dest/SKILL.md")"
      if [ "$expected" != "$actual" ]; then
        printf 'SKIP locally modified: %s\n' "$dest"; continue
      fi
      printf 'UPDATE %s\n' "$dest"
    else
      printf 'INSTALL %s\n' "$dest"
      if [ "$dry" -eq 0 ]; then mkdir "$dest"; fi
    fi
    if [ "$dry" -eq 0 ]; then
      cp "$src" "$dest/SKILL.md"
      fingerprint "$dest/SKILL.md" > "$marker"
    fi
  done
}
case "$target" in cursor|both) install_to "$root/.cursor/skills" ;; esac
case "$target" in claude|both) install_to "$root/.claude/skills" ;; esac
if [ "$dry" -eq 1 ]; then echo "Dry run: no files written."; else echo "Done. Open or restart your agent session and type / to find the skills."; fi
