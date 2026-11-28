#!/bin/bash
set -e

cd "$(dirname "$0")"

echo "=========================================="
echo "  🎬 拍摄与剪辑灵感库 · 一键上传 GitHub"
echo "=========================================="
echo ""

# 1. 初始化 Git 仓库（如果尚未初始化）
if [ ! -d ".git" ]; then
  echo "📦 正在初始化本地 Git 仓库 (main 分支)..."
  git init -b main
fi

# 2. 检查 Git 用户名和邮箱
if [ -z "$(git config user.name)" ]; then
  read -p "👤 首次使用请输入你的 Git 用户名（如 Frank）: " GIT_NAME
  git config user.name "${GIT_NAME:-Frank}"
fi

if [ -z "$(git config user.email)" ]; then
  read -p "📧 首次使用请输入你的 GitHub 邮箱: " GIT_EMAIL
  git config user.email "${GIT_EMAIL:-frank@example.com}"
fi

# 3. 检查远程仓库地址
REMOTE_URL=$(git remote get-url origin 2>/dev/null || true)
if [ -z "$REMOTE_URL" ]; then
  echo ""
  echo "🔗 尚未绑定 GitHub 仓库。"
  echo "   请先在 GitHub 新建一个空仓库（例如 film-inspiration-library），"
  echo "   然后把仓库地址粘贴到下面（如 https://github.com/你的用户名/film-inspiration-library.git）："
  read -p "👉 GitHub 仓库地址: " NEW_REMOTE
  if [ -z "$NEW_REMOTE" ]; then
    echo "❌ 未输入仓库地址，已取消上传。"
    read -n 1 -s -r -p "按任意键关闭窗口..."
    exit 1
  fi
  git remote add origin "$NEW_REMOTE"
  REMOTE_URL="$NEW_REMOTE"
fi

echo "🔗 目标仓库: $REMOTE_URL"
echo ""

# 4. 添加所有改动并提交
git add -A

if git diff --cached --quiet; then
  echo "✅ 本地没有新的改动需要提交，正在尝试同步到 GitHub..."
else
  TIMESTAMP=$(date "+%Y-%m-%d %H:%M")
  git commit -m "Update film inspiration library ($TIMESTAMP)"
  echo "✅ 已打包提交本地更新 ($TIMESTAMP)"
fi

# 5. 推送到 GitHub
echo "🚀 正在上传到 GitHub (main 分支)..."
if git push -u origin main; then
  echo ""
  echo "🎉 上传成功！"
  echo "💡 提示：在 GitHub 仓库 Settings → Pages 中选择 main 分支 / (root)，"
  echo "   即可获得专属网址，明天爬山时直接用手机浏览器打开并勾选拍摄清单！"
else
  echo ""
  echo "⚠️  推送失败，常见原因："
  echo "   1. 首次推送需要在弹出窗口完成 GitHub 登录，或使用 Personal Access Token 作为密码。"
  echo "   2. 如果远程仓库不是空的，可以先运行: git pull --rebase origin main"
fi

echo ""
read -n 1 -s -r -p "按任意键关闭窗口..."
echo ""
