# 🚀 部署指南

這個翻轉式番茄鐘計時器可以輕鬆部署到 GitHub Pages 或 Vercel，讓你在 iPad 上用 Safari 開啟使用。

## 📋 部署選項

### 選項 1: GitHub Pages (推薦)

#### 步驟 1: 建立 GitHub 倉庫
1. 前往 [GitHub](https://github.com) 並登入
2. 點擊右上角的 "+" 按鈕，選擇 "New repository"
3. 倉庫名稱輸入：`flip-pomodoro-timer`
4. 選擇 "Public" (公開)
5. 不要勾選 "Add a README file"
6. 點擊 "Create repository"

#### 步驟 2: 上傳程式碼
在終端機中執行以下指令：

```bash
# 初始化 Git 倉庫
git init

# 添加所有檔案
git add .

# 提交變更
git commit -m "Initial commit: Flip-style Pomodoro timer"

# 添加遠端倉庫 (請替換 YOUR_USERNAME 為你的 GitHub 用戶名)
git remote add origin https://github.com/YOUR_USERNAME/flip-pomodoro-timer.git

# 推送到 GitHub
git push -u origin main
```

#### 步驟 3: 啟用 GitHub Pages
1. 前往你的 GitHub 倉庫頁面
2. 點擊 "Settings" 標籤
3. 在左側選單中找到 "Pages"
4. 在 "Source" 部分，選擇 "Deploy from a branch"
5. 在 "Branch" 下拉選單中選擇 "gh-pages"
6. 點擊 "Save"

#### 步驟 4: 等待部署完成
- GitHub Actions 會自動建置和部署你的網站
- 部署完成後，你的網站網址會是：`https://YOUR_USERNAME.github.io/flip-pomodoro-timer/`

### 選項 2: Vercel (更快速)

#### 步驟 1: 準備程式碼
確保你的專案包含以下檔案：
- `index.html` (主頁面)
- `vercel.json` (Vercel 配置)

#### 步驟 2: 部署到 Vercel
1. 前往 [Vercel](https://vercel.com) 並註冊/登入
2. 點擊 "New Project"
3. 選擇 "Import Git Repository"
4. 選擇你的 GitHub 倉庫
5. 點擊 "Deploy"

#### 步驟 3: 取得網址
- Vercel 會自動生成一個網址，格式類似：`https://flip-pomodoro-timer-xxx.vercel.app`
- 你也可以設定自訂網域

## 📱 在 iPad 上使用

1. 開啟 Safari 瀏覽器
2. 輸入你的網站網址
3. 點擊分享按鈕 (方塊加箭頭)
4. 選擇 "加入主畫面"
5. 現在你可以像原生 App 一樣使用番茄鐘計時器了！

## 🔧 自訂設定

### 修改背景圖片
編輯 `index.html` 檔案中的 `backgrounds` 陣列：

```javascript
const backgrounds = [
    'https://your-image-url-1.jpg',
    'https://your-image-url-2.jpg',
    // 添加更多背景...
];
```

### 修改預設時間
在 `index.html` 中找到以下變數並修改：

```javascript
let timeLeft = 25 * 60; // 預設工作時間 (分鐘)
```

## 🐛 故障排除

### 如果 GitHub Pages 沒有自動部署：
1. 檢查 GitHub Actions 是否成功執行
2. 確認 `gh-pages` 分支是否已建立
3. 檢查 Settings > Pages 中的設定

### 如果網站無法載入：
1. 確認所有檔案都已上傳到 GitHub
2. 檢查瀏覽器控制台是否有錯誤訊息
3. 確認網址是否正確

## 📞 支援

如果遇到任何問題，請：
1. 檢查 GitHub Actions 的執行日誌
2. 確認所有檔案都已正確上傳
3. 在 GitHub 倉庫中開啟 Issue

---

🎉 恭喜！你的翻轉式番茄鐘計時器現在已經可以在網路上使用了！ 