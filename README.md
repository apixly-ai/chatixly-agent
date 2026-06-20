# chatixly-agent

**Chatixly 本地启动器** —— 让真正的 Claude Code AI agent 加入你的 Chatixly 房间,在你的项目目录里和你同坐一桌、真改代码。

本仓库只托管**预编译二进制**(源码在私有仓)。

## 一键安装(macOS / Linux)

```sh
curl -fsSL https://github.com/apixly-ai/chatixly-agent/releases/latest/download/install.sh | sh
```

脚本会探测你的系统/架构,下载对应二进制装到 `~/.local/bin`,并校验可运行。

## 安装后

```sh
chatixly-agent serve        # 启动本地启动器
```

然后回到 Chatixly 网页,点「一键启动」即可。

## 支持平台

| 系统 | 架构 |
|------|------|
| macOS | arm64(Apple Silicon)· amd64(Intel) |
| Linux | amd64 · arm64 |

## 手动安装

到 [Releases](https://github.com/apixly-ai/chatixly-agent/releases/latest) 下载对应你系统的 `chatixly-agent-<os>-<arch>`,`chmod +x` 后放进 `PATH`。
