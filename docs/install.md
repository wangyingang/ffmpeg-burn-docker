# 安装指南

## 前置条件

- 已安装 Docker，且 `docker run` 可用
- 已安装 `make`

## 安装脚本

在仓库根目录执行：

```bash
make install
```

默认安装路径：`~/.local/bin/ffmpeg-burn-docker`

请确认 `~/.local/bin` 已加入 `PATH`。

## 卸载

```bash
make uninstall
```

## 安装后验证

```bash
command -v ffmpeg-burn-docker
ffmpeg-burn-docker -version
```

第二条命令会实际拉起 Docker 容器执行 FFmpeg。

## 中文字幕推荐字体准备（可选）

为减少缺字和 fallback 问题，建议安装覆盖完整的 CJK 字体。

```bash
# 二选一（也可以都装）
brew install --cask font-noto-sans-cjk-sc
# 或
brew install --cask font-source-han-sans-vf
```

可选地统一准备一个字体目录（便于在 `fontsdir` 中固定路径）：

```bash
mkdir -p "$HOME/fonts"
cp -R "$HOME/Library/Fonts/"*Noto* "$HOME/fonts/" 2>/dev/null || true
cp -R "$HOME/Library/Fonts/"*SourceHan* "$HOME/fonts/" 2>/dev/null || true
ls -lh "$HOME/fonts"
```
