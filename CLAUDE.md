# 个人助理 Android 项目

这是一个基于 Android + Kotlin + Jetpack Compose 的个人助理应用项目。

## 项目结构

```
.
├── app/                          # Android 应用模块
│   ├── build.gradle.kts
│   └── src/
│       ├── main/
│       │   ├── AndroidManifest.xml
│       │   ├── java/com/example/assistant/
│       │   │   ├── MainActivity.kt
│       │   │   ├── PersonalAssistantApp.kt
│       │   │   ├── data/
│       │   │   ├── navigation/
│       │   │   └── ui/{screens,theme}
│       │   └── res/
│       ├── test/                 # JVM 单元测试
│       └── androidTest/          # Instrumented 测试
├── build.gradle.kts              # 顶层构建脚本
├── settings.gradle.kts
├── gradle/
│   ├── libs.versions.toml        # Version Catalog（依赖统一管理）
│   └── wrapper/
└── gradlew / gradlew.bat
```

## 命令

- `./gradlew :app:assembleDebug` — 构建 Debug APK
- `./gradlew :app:installDebug` — 安装到已连接设备
- `./gradlew test` — 运行 JVM 单元测试
- `./gradlew connectedAndroidTest` — 运行设备上的仪器测试
- `./gradlew lint` — Android Lint 检查
- `./gradlew clean` — 清理构建产物

## 依赖与版本

所有依赖与版本统一在 `gradle/libs.versions.toml` 中维护。修改依赖请优先编辑 Version Catalog，再在 `app/build.gradle.kts` 中通过 `libs.xxx` 引用。

## 命名约定

- 包名：`com.example.assistant`
- Compose 屏幕：`xxxScreen.kt`，文件内导出 `@Composable fun XxxScreen(...)`
- 数据/模型：`data/` 目录，纯 Kotlin data class
- 导航：`navigation/PersonalAssistantNavGraph.kt`

## 注意事项

- minSdk = 26，targetSdk/compileSdk = 35
- 仅使用 AndroidX，不要引入旧的 support-v4 / appcompat 之外的兼容包
- 颜色与字体优先通过 `MaterialTheme` 引用，避免硬编码
- 主题支持动态取色（Android 12+），同时提供静态 Light/Dark 备份方案
