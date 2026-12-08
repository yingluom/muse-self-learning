#!/usr/bin/env bash
# log-method.sh — append a verified method to the methods ledger.
#
# Usage:
#   log-method.sh "Method title" "Problem" "Method" "How verified" "Limits"
#
# Ledger path defaults to ~/workspace/methods/methods.md
# Override with METHODS_LEDGER=/path/to/methods.md
set -euo pipefail

LEDGER="${METHODS_LEDGER:-$HOME/workspace/methods/methods.md}"
TODAY="$(date +%F)"

if [ "$#" -ne 5 ]; then
  echo "usage: $0 \"title\" \"problem\" \"method\" \"verified\" \"limits\"" >&2
  exit 1
fi

mkdir -p "$(dirname "$LEDGER")"
if [ ! -f "$LEDGER" ]; then
  cat > "$LEDGER" <<'EOF'
# 方法库（Methods Ledger）

验证过的方法记在这里。格式：问题 / 方法 / 验证 / 复用次数 / 适用边界。
复用成功 3 次以上的方法升级为独立技能，条目改为一行索引。
EOF
fi

# Add today's date heading if it is not the last heading in the file.
if ! grep -q "^## $TODAY\$" "$LEDGER"; then
  printf '\n## %s\n' "$TODAY" >> "$LEDGER"
fi

cat >> "$LEDGER" <<EOF

### $1
- 问题：$2
- 方法：$3
- 验证：$TODAY，$4
- 复用：1 次（$TODAY）
- 边界：$5
EOF

echo "logged: $1 -> $LEDGER"
