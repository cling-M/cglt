#!/usr/bin/env zsh
# install.sh —— 一行搞定：注册 cglt 命令 + 配好 PATH

set -e

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
TARGET="$REPO_DIR/cglt.py"
BIN="$HOME/.local/bin"

[ -f "$TARGET" ] || { echo "❌ 请在仓库根目录运行"; exit 1; }
command -v python3 >/dev/null || { echo "❌ 需要 Python3，请先安装"; exit 1; }

mkdir -p "$BIN"
cat > "$BIN/cglt" <<EOF
#!/bin/sh
exec python3 "$TARGET" "\$@"
EOF
chmod +x "$BIN/cglt"

# 自动把 ~/.local/bin 加进 PATH（zsh / bash 都处理）
add_path() {
  local rc="$1"
  [ -f "$rc" ] || touch "$rc"
  grep -qF "$BIN" "$rc" 2>/dev/null || {
    printf '\n# cglt\nexport PATH="%s:$PATH"\n' "$BIN" >> "$rc"
  }
}
[ -n "$ZSH_VERSION" ] && add_path "$HOME/.zshrc"
[ -n "$BASH_VERSION" ] && add_path "$HOME/.bash_profile"
# 兜底：两个都加，谁用谁生效
add_path "$HOME/.zshrc"
add_path "$HOME/.bash_profile"

echo "✅ 装好了！现在执行："
echo "   source ~/.zshrc   （或 source ~/.bash_profile）"
echo "   然后敲：cglt"