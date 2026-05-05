#!/usr/bin/env bash
# 安装并配置 Android 构建环境（idempotent）。
# 适用于 Cursor Cloud Agent / 任意 Ubuntu 24.04 主机。
#
# - OpenJDK 21（如缺失则 apt 安装）
# - Android command-line tools
# - platform-tools, platforms;android-35, build-tools;35.0.0
# - 在工作区根目录写入 local.properties
#
# 可通过环境变量覆盖：
#   ANDROID_HOME            默认 $HOME/android-sdk
#   CMDLINE_TOOLS_VERSION   默认 11076708 (commandlinetools-linux-<ver>_latest.zip)
#   ANDROID_PLATFORM        默认 android-35
#   ANDROID_BUILD_TOOLS     默认 35.0.0

set -euo pipefail

log() { printf '\033[1;34m[setup-android]\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m[setup-android]\033[0m %s\n' "$*" >&2; }
die() { printf '\033[1;31m[setup-android]\033[0m %s\n' "$*" >&2; exit 1; }

WORKSPACE_DIR="${WORKSPACE_DIR:-$(cd "$(dirname "$0")/.." && pwd)}"
ANDROID_HOME="${ANDROID_HOME:-$HOME/android-sdk}"
CMDLINE_TOOLS_VERSION="${CMDLINE_TOOLS_VERSION:-13114758}"
ANDROID_PLATFORM="${ANDROID_PLATFORM:-android-35}"
ANDROID_BUILD_TOOLS="${ANDROID_BUILD_TOOLS:-35.0.0}"

export ANDROID_HOME
export ANDROID_SDK_ROOT="$ANDROID_HOME"

# 1) JDK 21
ensure_jdk() {
  if command -v javac >/dev/null 2>&1; then
    local v
    v="$(javac -version 2>&1 | awk '{print $2}')"
    case "$v" in
      21*|22*|23*) log "已检测到 JDK $v"; return 0 ;;
    esac
    warn "已检测到 JDK $v，但建议 21+。继续安装 OpenJDK 21。"
  fi

  log "安装 OpenJDK 21（headless）..."
  if command -v sudo >/dev/null 2>&1 && [ "$EUID" -ne 0 ]; then
    sudo apt-get update -y
    sudo DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      openjdk-21-jdk-headless ca-certificates curl unzip
  else
    apt-get update -y
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      openjdk-21-jdk-headless ca-certificates curl unzip
  fi
}

# 2) Android command-line tools -> $ANDROID_HOME/cmdline-tools/latest
ensure_cmdline_tools() {
  local sdkmanager="$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
  if [ -x "$sdkmanager" ]; then
    log "已检测到 cmdline-tools：$sdkmanager"
    return 0
  fi

  log "下载 Android command-line tools (rev $CMDLINE_TOOLS_VERSION)..."
  mkdir -p "$ANDROID_HOME/cmdline-tools"
  local tmp
  tmp="$(mktemp -d)"
  trap 'rm -rf "$tmp"' RETURN
  curl -fsSL -o "$tmp/cmdline-tools.zip" \
    "https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip"
  unzip -q "$tmp/cmdline-tools.zip" -d "$tmp"
  rm -rf "$ANDROID_HOME/cmdline-tools/latest"
  mv "$tmp/cmdline-tools" "$ANDROID_HOME/cmdline-tools/latest"
  log "cmdline-tools 已安装到 $ANDROID_HOME/cmdline-tools/latest"
}

# 3) Accept licenses + install required SDK packages
install_sdk_packages() {
  local sdkmanager="$ANDROID_HOME/cmdline-tools/latest/bin/sdkmanager"
  [ -x "$sdkmanager" ] || die "未找到 sdkmanager：$sdkmanager"

  log "接受 Android SDK licenses..."
  yes | "$sdkmanager" --licenses >/dev/null 2>&1 || true

  log "安装：platform-tools / platforms;${ANDROID_PLATFORM} / build-tools;${ANDROID_BUILD_TOOLS}"
  "$sdkmanager" --install \
    "platform-tools" \
    "platforms;${ANDROID_PLATFORM}" \
    "build-tools;${ANDROID_BUILD_TOOLS}" >/dev/null
}

# 4) 写入 local.properties（Gradle 需要）
write_local_properties() {
  local target="$WORKSPACE_DIR/local.properties"
  log "写入 $target"
  printf 'sdk.dir=%s\n' "$ANDROID_HOME" > "$target"
}

# 5) 把 ANDROID_HOME 暴露给后续 shell（best-effort）
export_for_shell() {
  if [ -n "${GITHUB_ENV:-}" ]; then
    {
      echo "ANDROID_HOME=$ANDROID_HOME"
      echo "ANDROID_SDK_ROOT=$ANDROID_HOME"
      echo "PATH=$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"
    } >> "$GITHUB_ENV"
  fi
}

main() {
  ensure_jdk
  ensure_cmdline_tools
  install_sdk_packages
  write_local_properties
  export_for_shell

  log "完成。摘要："
  log "  JAVA      : $(javac -version 2>&1)"
  log "  ANDROID_HOME = $ANDROID_HOME"
  log "  platforms : $(ls "$ANDROID_HOME/platforms" 2>/dev/null | tr '\n' ' ')"
  log "  build-tools: $(ls "$ANDROID_HOME/build-tools" 2>/dev/null | tr '\n' ' ')"
}

main "$@"
