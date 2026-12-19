#!/usr/bin/env sh
# Gradle wrapper 啟動腳本（首次運行會按 gradle-wrapper.properties 自動下載 gradle）
exec ./gradle/wrapper/gradle-wrapper.jar "$@" 2>/dev/null || \
  echo "請用 Android Studio 打開本工程構建，或先放置 gradle-wrapper.jar 後再執行。"
