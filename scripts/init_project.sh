#!/usr/bin/env bash
# 从本模板派生新项目：复制模板 → 删除副本中的本脚本 → 替换 <项目名> 占位符
# 用法: scripts/init_project.sh <项目名>   （在当前目录生成 ./<项目名>/）
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "用法: $0 <项目名>" >&2
  exit 1
fi

NAME="$1"
case "$NAME" in
  ""|*/*|*\\*|*'|'*|*'&'*)
    echo "错误: 项目名不能包含 / \\ | & 字符" >&2
    exit 1
    ;;
esac

TEMPLATE_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="./$NAME"

if [ -e "$TARGET" ]; then
  echo "错误: $TARGET 已存在" >&2
  exit 1
fi

# 1. 复制模板（tar 打包排除 .git，新项目自己 git init）
mkdir -p "$TARGET"
(cd "$TEMPLATE_ROOT" && tar cf - --exclude=.git .) | (cd "$TARGET" && tar xf -)

# 2. 新项目不保留本脚本
rm -f "$TARGET/scripts/init_project.sh"

# 3. 替换 <项目名>（仅标题行等少数处会命中；sed -i.bak 兼容 GNU/BSD）
FILES="$(grep -rl '<项目名>' "$TARGET" || true)"
if [ -n "$FILES" ]; then
  echo "$FILES" | while IFS= read -r f; do
    sed -i.bak "s|<项目名>|$NAME|g" "$f"
  done
  find "$TARGET" -name '*.bak' -delete
fi

cat <<EOF
已生成 $TARGET/
后续：
  cd $NAME && git init
  填写 project_object.md（目标层）与 doc/design/（各篇分工见 doc/design/README.md）
  代码放 src/，测试放 tests/
  文件内的 <尖括号> 占位与 <!-- TODO --> 注释即待填项
EOF
