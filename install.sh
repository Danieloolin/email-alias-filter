#!/usr/bin/env bash
set -euo pipefail

agent="${1:-codex}"
source_path="${2:-}"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
temp_root=""

if [[ -n "$source_path" && -d "$source_path" ]]; then
  repo_root="$(cd "$source_path" && pwd)"
elif [[ "$source_path" =~ ^https?:// ]]; then
  temp_root="$(mktemp -d)"
  git clone --depth 1 "$source_path" "$temp_root" >/dev/null
  repo_root="$temp_root"
fi

case "$agent" in
  codex)
    from="$repo_root/email-alias-filter"
    to="$HOME/.codex/skills/email-alias-filter"
    ;;
  openclaw)
    from="$repo_root/openclaw/email_alias_filter"
    to="$HOME/.openclaw/skills/email_alias_filter"
    ;;
  hermes)
    from="$repo_root/skills/email-alias-filter"
    to="$HOME/.hermes/skills/email-alias-filter"
    ;;
  *)
    echo "Usage: install.sh [codex|openclaw|hermes] [repo-path-or-git-url]" >&2
    exit 1
    ;;
esac

if [[ ! -d "$from" ]]; then
  echo "Skill source not found: $from" >&2
  exit 1
fi

mkdir -p "$(dirname "$to")"
rm -rf "$to"
cp -R "$from" "$to"

if [[ -n "$temp_root" ]]; then
  rm -rf "$temp_root"
fi

echo "Installed Email Alias Filter for $agent at $to"
