#!/bin/bash
set -e

cd "$(dirname "$0")"

REPO_URL="https://github.com/frankchen19918281-max/film-inspiration-library.git"
PAGES_URL="https://frankchen19918281-max.github.io/film-inspiration-library/"

echo "=========================================="
echo "  🎬 拍摄与剪辑灵感库 · 一键上传 GitHub"
echo "=========================================="
echo ""

# 确保使用 macOS 钥匙串保存凭据（Token 不写入脚本，安全不泄露）
git config credential.helper osxkeychain

# 确保远程仓库已绑定
if ! git remote get-url origin >/dev/null 2>&1; then
  git remote add origin "$REPO_URL"
fi

# 打包所有本地更新
git add -A

if git diff --cached --quiet; then
  echo "ℹ️  本地暂无新改动，正在同步到 GitHub..."
else
  TIMESTAMP=$(date "+%Y-%m-%d %H:%M")
  git commit -m "Update film inspiration library ($TIMESTAMP)"
  echo "✅ 已提交本地更新 ($TIMESTAMP)"
fi

# 推送到 main 分支
echo "🚀 正在上传到 GitHub..."
if git push -u origin main; then
  echo ""
  echo "🎉 上传成功！"
  echo "📱 手机预览地址: $PAGES_URL"
  echo "📦 仓库地址:     https://github.com/frankchen19918281-max/film-inspiration-library"
else
  echo ""
  echo "⚠️  检测到远端有新提交，正在自动合并并重试..."
  git pull --rebase origin main && git push -u origin main && {
    echo ""
    echo "🎉 合并并上传成功！"
    echo "📱 手机预览地址: $PAGES_URL"
  }
fi

echo ""
read -n 1 -s -r -p "按任意键关闭窗口..."
echo ""
