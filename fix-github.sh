#!/bin/bash

# GitHub 推送问题修复脚本

echo "🔧 GitHub 连接问题修复脚本"
echo ""

# 检查网络连接
echo "1. 检查网络连接..."
if ping -c 1 github.com &> /dev/null; then
    echo "✅ 网络连接正常"
else
    echo "❌ 网络连接失败"
    echo "请检查网络连接"
    exit 1
fi

# 检查 Git 配置
echo ""
echo "2. 检查 Git 配置..."
if git config --global user.name &> /dev/null && git config --global user.email &> /dev/null; then
    echo "✅ Git 用户配置正常"
else
    echo "❌ Git 用户未配置"
    echo "请运行以下命令配置："
    echo "git config --global user.name 'Your Name'"
    echo "git config --global user.email 'your.email@example.com'"
fi

# 设置凭据存储
echo ""
echo "3. 配置 Git 凭据存储..."
git config --global credential.helper store
echo "✅ 已配置凭据存储"

# 提示用户输入 GitHub 凭据
echo ""
echo "4. 请输入 GitHub 凭据："
echo "请访问: https://github.com/settings/tokens"
echo "生成 Personal Access Token (classic)"
echo "权限需要: repo (全选)"
echo ""
read -p "GitHub 用户名: " username
read -s -p "Personal Access Token: " token
echo ""

# 测试连接
echo ""
echo "5. 测试 GitHub 连接..."
if echo "$token" | git ls-remote https://$username@github.com/Aertes/frontend-to-agent-journey.git &> /dev/null; then
    echo "✅ GitHub 连接成功"
else
    echo "❌ GitHub 连接失败"
    echo "请检查用户名和令牌"
    exit 1
fi

# 尝试推送
echo ""
echo "6. 尝试推送代码..."
if git push --set-upstream origin main; then
    echo "✅ 推送成功！"
else
    echo "❌ 推送失败"
    echo "可能的原因："
    echo "- 令牌权限不足"
    echo "- 仓库不存在或无权限"
    echo "- 分支名称不匹配"
fi