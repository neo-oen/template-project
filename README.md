# 个人助理 (Personal Assistant)

一个基于 Android (Kotlin + Jetpack Compose + Material 3) 的个人助理应用，作为生活与工作管理的入口。

## 功能预览

- 首页：个性化问候 + 快捷入口 + 今日任务
- 任务：勾选待办、查看进度
- 笔记：浏览速记内容
- 设置：深色模式、通知开关、语言、关于

UI 全部使用 Jetpack Compose 编写，并支持 Android 12+ 的 Material You 动态取色。

## 技术栈

- 语言：Kotlin 2.0
- UI：Jetpack Compose（BOM 2024.12.01）+ Material 3
- 导航：androidx.navigation:navigation-compose
- 构建：Android Gradle Plugin 8.7.3 + Gradle 8.10.2
- 最低 SDK：Android 8.0 (API 26)
- 目标 SDK：Android 15 (API 35)

## 目录结构

```
.
├── app/
│   ├── build.gradle.kts          # 模块构建脚本
│   └── src/main/
│       ├── AndroidManifest.xml
│       ├── java/com/example/assistant/
│       │   ├── MainActivity.kt
│       │   ├── PersonalAssistantApp.kt
│       │   ├── data/             # 示例数据模型
│       │   ├── navigation/       # 底部导航 NavGraph
│       │   └── ui/
│       │       ├── screens/      # Home / Tasks / Notes / Settings
│       │       └── theme/        # Color / Type / Theme
│       └── res/                  # 字符串、主题、图标资源
├── build.gradle.kts              # 顶层构建脚本
├── settings.gradle.kts
├── gradle/
│   ├── libs.versions.toml        # Version Catalog
│   └── wrapper/
└── gradlew, gradlew.bat
```

## 快速开始

### 用 Android Studio 打开

1. 使用 Android Studio Hedgehog (2023.1) 或更新版本
2. 选择 “Open an existing project”，指向本仓库根目录
3. 等待 Gradle 同步完成
4. 选择运行设备 / 模拟器，点击 Run

### 命令行构建

```bash
./gradlew :app:assembleDebug
```

构建产物位于 `app/build/outputs/apk/debug/app-debug.apk`。

### 运行单元测试

```bash
./gradlew test
```

## 后续路线（建议）

- 接入本地数据库（Room）存储任务和笔记
- 接入 LLM API 实现“向助理提问”
- 加入语音输入与提醒推送（WorkManager + AlarmManager）
- 加入用户账户与云同步
