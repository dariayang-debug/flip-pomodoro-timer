#!/bin/bash

# 翻轉式番茄鐘計時器 - 快速部署腳本
echo "🚀 翻轉式番茄鐘計時器 - 快速部署腳本"
echo "=================================="

# 檢查 Git 是否已安裝
if ! command -v git &> /dev/null; then
    echo "❌ 錯誤：Git 未安裝，請先安裝 Git"
    exit 1
fi

# 檢查是否在 Git 倉庫中
if [ ! -d ".git" ]; then
    echo "📁 初始化 Git 倉庫..."
    git init
fi

# 添加所有檔案
echo "📝 添加檔案到 Git..."
git add .

# 提交變更
echo "💾 提交變更..."
git commit -m "Deploy flip-style Pomodoro timer"

# 詢問 GitHub 用戶名
echo ""
echo "請輸入你的 GitHub 用戶名："
read github_username

# 檢查是否已有遠端倉庫
if git remote get-url origin &> /dev/null; then
    echo "🔄 更新遠端倉庫..."
    git remote set-url origin "https://github.com/$github_username/flip-pomodoro-timer.git"
else
    echo "🔗 添加遠端倉庫..."
    git remote add origin "https://github.com/$github_username/flip-pomodoro-timer.git"
fi

# 推送到 GitHub
echo "📤 推送到 GitHub..."
git push -u origin main

echo ""
echo "✅ 部署完成！"
echo ""
echo "📋 接下來請執行以下步驟："
echo "1. 前往 https://github.com/$github_username/flip-pomodoro-timer"
echo "2. 點擊 Settings 標籤"
echo "3. 在左側選單中找到 Pages"
echo "4. 在 Source 部分選擇 'Deploy from a branch'"
echo "5. 在 Branch 下拉選單中選擇 'gh-pages'"
echo "6. 點擊 Save"
echo ""
echo "🌐 你的網站網址將會是："
echo "https://$github_username.github.io/flip-pomodoro-timer/"
echo ""
echo "📱 在 iPad 上使用："
echo "1. 開啟 Safari 瀏覽器"
echo "2. 輸入上述網址"
echo "3. 點擊分享按鈕，選擇 '加入主畫面'"
echo ""
echo "🎉 享受你的翻轉式番茄鐘計時器！" 