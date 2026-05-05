# 快速截圖指南

## 🚀 最簡單的方法：使用模擬器

### Android 模擬器截圖步驟

1. **打開 Android Studio**
2. **創建/啟動模擬器**:
   - 點擊 AVD Manager
   - 創建以下設備（如果還沒有）:
     - **手機**: Pixel 5 (1080 x 2340)
     - **7 吋平板**: Nexus 7 (1200 x 1920) 
     - **10 吋平板**: Pixel C (2560 x 1800)

3. **運行應用**:
   ```bash
   flutter run
   ```

4. **截圖**:
   - 在模擬器右側工具欄點擊 📷 圖標
   - 或按 `Ctrl + S` (Windows) / `Cmd + S` (Mac)
   - 截圖會自動儲存

### iOS 模擬器截圖步驟

1. **打開 Xcode**
2. **啟動模擬器**:
   - 選擇設備:
     - **手機**: iPhone 14 Pro
     - **7 吋平板**: iPad mini
     - **10 吋平板**: iPad Pro 12.9"

3. **運行應用**:
   ```bash
   flutter run
   ```

4. **截圖**:
   - 按 `Cmd + S` (Mac)
   - 截圖會自動儲存在桌面

## 📱 建議截圖的頁面

### 1. 主畫面 (HomePage)
- 顯示遊戲標題和開始按鈕
- 展示背景動畫效果

### 2. 關卡選擇頁面 (LevelSelectionPage)
- 顯示關卡網格
- 展示解鎖進度

### 3. 遊戲畫面 (ColorMemoryGamePage)
- 記憶階段：顯示彩色網格
- 著色階段：顯示空白網格和顏色選擇器

### 4. 商店頁面 (Shop)
- 顯示硬幣購買選項

### 5. 設定頁面 (Settings)
- 顯示語言選項和其他設定

## 📐 截圖尺寸對照表

| 設備類型 | 推薦尺寸 | 模擬器設備 |
|---------|---------|-----------|
| 手機 | 1080 x 1920 | Pixel 5, Pixel 6 |
| 7 吋平板 | 1200 x 1920 | Nexus 7 |
| 10 吋平板 | 2560 x 1600 | Pixel C, Nexus 10 |

## 💾 組織截圖檔案

建議創建以下資料夾結構：

```
screenshots/
├── phone/
│   ├── 01_home.png
│   ├── 02_level_selection.png
│   ├── 03_gameplay_memorize.png
│   ├── 04_gameplay_color.png
│   ├── 05_shop.png
│   └── 06_settings.png
├── tablet_7inch/
│   ├── 01_home.png
│   ├── 02_level_selection.png
│   └── 03_gameplay.png
└── tablet_10inch/
    ├── 01_home.png
    ├── 02_level_selection.png
    └── 03_gameplay.png
```

## ⚡ 快速命令

### 使用 ADB 批量截圖 (Android)

```bash
# 連接設備後
adb shell screencap -p /sdcard/screenshot_01.png
adb pull /sdcard/screenshot_01.png screenshots/phone/01_home.png
```

### 批量重命名截圖

```bash
# Windows PowerShell
Get-ChildItem *.png | ForEach-Object { $i=1 } { Rename-Item $_ -NewName "screenshot_$i.png"; $i++ }

# Mac/Linux
i=1; for file in *.png; do mv "$file" "screenshot_$i.png"; ((i++)); done
```

## ✅ 截圖檢查清單

截圖前確保：
- [ ] 應用運行在發布模式 (`flutter run --release`)
- [ ] 使用真實的遊戲數據（不是測試數據）
- [ ] 截圖清晰，沒有模糊
- [ ] 截圖展示應用核心功能
- [ ] 所有 UI 元素都正確顯示
- [ ] 沒有顯示個人敏感信息

## 🎨 截圖後處理（可選）

如果需要添加文字說明或設備框架：

1. **使用 Photoshop/GIMP** 添加文字
2. **使用 Frameit** (Fastlane) 添加設備框架
3. **使用在線工具**:
   - https://www.appstorescreenshot.com/
   - https://screenshots.pro/

## 📝 上傳到 Google Play Console

1. 登入 [Google Play Console](https://play.google.com/console)
2. 選擇您的應用
3. 進入「商店發布」→「主要商店資訊」
4. 上傳截圖到對應的設備類型區域

