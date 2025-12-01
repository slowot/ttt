#!/usr/bin/env bash
set -e
set -u
set -o pipefail

# 默认仓库名为当前目录名称
REPO_NAME=$(basename "$PWD")

# 可以通过参数指定 repo 名称
if [ $# -ge 1 ]; then
  REPO_NAME="$1"
fi

echo "Repo name: $REPO_NAME"

# 如果没有 .git，则初始化
if [ ! -d ".git" ]; then
  echo "Initializing git repo..."
  git init -b main
else
  echo "Git repo already initialized."
fi

# 添加所有文件并 commit
git add .
git commit -m "Initial commit" || true

# 使用 gh CLI 创建 GitHub 仓库
echo "Creating GitHub repo (public)..."
gh repo create "$REPO_NAME" --public --source=. --remote=origin --push

echo "✅ Done. Repository created and pushed: $REPO_NAME"
