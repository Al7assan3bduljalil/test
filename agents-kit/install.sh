#!/usr/bin/env bash
# الاستخدام:
#   ./install.sh /path/to/project   # تثبيت في مشروع معيّن
#   ./install.sh --global           # تثبيت لكل المشاريع (~/.claude/agents)
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
if [ "${1:-}" = "--global" ]; then
  mkdir -p ~/.claude/agents
  cp "$here"/agents/*.md ~/.claude/agents/
  echo "تم التثبيت في ~/.claude/agents"
  exit 0
fi
target="${1:?حدد مسار المشروع أو --global}"
mkdir -p "$target/.claude/agents"
cp "$here"/agents/*.md "$target/.claude/agents/"
if ! grep -q "توزيع أدوار الوكلاء" "$target/CLAUDE.md" 2>/dev/null; then
  { echo; cat "$here/ROUTING.md"; } >> "$target/CLAUDE.md"
fi
echo "تم التثبيت في $target"
