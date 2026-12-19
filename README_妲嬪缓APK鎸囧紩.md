# 學警出更 — Android APK 構建指引

本資料夾係一個**完整可直接構建嘅 Android WebView 工程**，
把你嘅遊戲（index.html）包成原生 Android App（APK）。

---

## 🚀 最簡單：用 Android Studio（建議）

1. 下載安裝 **Android Studio**：https://developer.android.com/studio
2. 打開 Android Studio → **Open** → 揀呢個 `apk_project` 資料夾
3. 等 Gradle 同步完成（首次要下載依賴，需上網）
4. 選單 **Build → Build Bundle(s) / APK(s) → Build APK(s)**
5. 完成後彈窗會話你 APK 位置，一般在：
   `apk_project/app/build/outputs/apk/debug/app-debug.apk`
6. 將個 APK 傳去手機，容許「安裝未知來源應用」即可安裝

> 要出**正式發行版**（release）：Build → Generate Signed Bundle/APK → 揀 APK → 建立 keystore 簽名。

---

## ⚡ 命令行構建（已裝 Android SDK 的話）

```bash
cd apk_project
# 確保已設 ANDROID_HOME，例如：
export ANDROID_HOME=$HOME/Android/Sdk
./gradlew assembleDebug
# 產物：app/build/outputs/apk/debug/app-debug.apk
```

---

## 📦 工程結構

```
apk_project/
├── build.gradle              # 頂層
├── settings.gradle
├── gradle.properties
├── gradlew / gradlew.bat     # Gradle Wrapper（首次會自動下載 gradle）
├── gradle/wrapper/...
└── app/
    ├── build.gradle          # App 級（applicationId / 版本 / SDK 版本）
    ├── proguard-rules.pro
    └── src/main/
        ├── AndroidManifest.xml
        ├── assets/index.html   ← 你嘅遊戲（最新版本）
        ├── res/...             # 圖標、字串
        └── java/com/yuanbao/hkp/patrol/MainActivity.java
```

---

## 🔧 常用改動

| 想改咩 | 去邊度改 |
|---|---|
| App 名稱 | `app/src/main/res/values/strings.xml` → `app_name` |
| 包名（applicationId） | `app/build.gradle` → `applicationId` |
| 版本號 | `app/build.gradle` → `versionCode` / `versionName` |
| 最低 Android 版本 | `app/build.gradle` → `minSdk` |
| 替換遊戲內容 | 覆蓋 `app/src/main/assets/index.html` |
| App 圖標 | 替換 `app/src/main/res/mipmap-*/ic_launcher.png` |

---

## ⚠️ 注意

- 本工程用 **WebView 載入本地 assets/index.html**，完全**離線可玩**，唔使網絡。
- 下載畢業證書功能：網頁內 canvas 轉 dataURL，經 WebView DownloadListener
  存到手機 `Android/data/com.yuanbao.hkp.patrol/files/Downloads/`。
- 若想上架 Google Play，需要自己嘅簽名 keystore 同私隱政策，呢度只提供本機構建。
