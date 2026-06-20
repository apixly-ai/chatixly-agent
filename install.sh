#!/bin/sh
# Chatixly 本地启动器(chatixly-agent)一键安装脚本。
# 用法:  curl -fsSL https://github.com/apixly-ai/chatixly-agent/releases/latest/download/install.sh | sh
# 它会探测你的系统/架构,下载对应的预编译二进制,装到 ~/.local/bin,并校验可运行。
set -eu

REPO="apixly-ai/chatixly-agent"
BIN="chatixly-agent"
INSTALL_DIR="${CHATIXLY_INSTALL_DIR:-$HOME/.local/bin}"

# --- 探测系统 ---
os="$(uname -s)"
case "$os" in
  Darwin) OS=darwin ;;
  Linux)  OS=linux ;;
  *) echo "✗ 暂不支持的系统: $os(目前支持 macOS / Linux)" >&2; exit 1 ;;
esac

# --- 探测架构 ---
arch="$(uname -m)"
case "$arch" in
  arm64|aarch64) ARCH=arm64 ;;
  x86_64|amd64)  ARCH=amd64 ;;
  *) echo "✗ 暂不支持的架构: $arch" >&2; exit 1 ;;
esac

ASSET="${BIN}-${OS}-${ARCH}"
URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"

echo "→ 下载 chatixly-agent (${OS}/${ARCH})…"
mkdir -p "$INSTALL_DIR"
TMP="$(mktemp)"
if command -v curl >/dev/null 2>&1; then
  curl -fSL "$URL" -o "$TMP"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$TMP" "$URL"
else
  echo "✗ 需要 curl 或 wget 才能下载" >&2; exit 1
fi
chmod +x "$TMP"
mv "$TMP" "$INSTALL_DIR/$BIN"
echo "✓ 已安装到 $INSTALL_DIR/$BIN"

# --- 校验可运行 ---
if ! "$INSTALL_DIR/$BIN" help >/dev/null 2>&1; then
  echo "✗ 安装的二进制无法运行,请反馈(可能是下载损坏)。" >&2
  exit 1
fi

# --- PATH 提示 ---
case ":$PATH:" in
  *":$INSTALL_DIR:"*) PATH_OK=1 ;;
  *) PATH_OK=0 ;;
esac

echo ""
echo "✓ 安装成功!下一步:"
n=1
if [ "$PATH_OK" = "0" ]; then
  echo "  ${n}) 把启动器目录加入 PATH(把下面这行加到 ~/.zshrc 或 ~/.bashrc):"
  echo "       export PATH=\"$INSTALL_DIR:\$PATH\""
  echo "     然后重开终端,或先临时执行:  export PATH=\"$INSTALL_DIR:\$PATH\""
  n=$((n + 1))
fi
echo "  ${n}) 启动本地启动器:  $BIN serve"
n=$((n + 1))
echo "  ${n}) 回到 Chatixly 网页,点「一键启动」即可让 AI agent 同坐一桌。"
