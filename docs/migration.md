# 从 ffmpeg-smart 迁移

## 迁移结论

`ffmpeg-smart` 已被移除，统一改为 `ffmpeg-burn-docker`。

新命令不再自动判断，不再做本地/容器切换，只会调用 Docker 中的 FFmpeg。

## 命令替换

```bash
# 旧
ffmpeg-smart -i in.mp4 -vf "subtitles=sub.srt" out.mp4

# 新
ffmpeg-burn-docker -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

## 环境变量替换

已移除：

- `SMART_FFMPEG_LOCAL`
- `SMART_FFMPEG_BACKEND`
- `SMART_FFMPEG_IMAGE`

新增：

- `BURN_FFMPEG_IMAGE`
- `BURN_FONTS_DIR`（默认 `~/Library/Fonts`，设为空可关闭默认字体目录挂载）

示例：

```bash
BURN_FFMPEG_IMAGE=ghcr.io/linuxserver/ffmpeg:latest \
ffmpeg-burn-docker -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

可选：通过脚本参数覆盖字体目录挂载路径：

```bash
ffmpeg-burn-docker --fonts-dir "$HOME/Library/Fonts" \
  -i in.mp4 -vf "subtitles=sub.srt:fontsdir=$HOME/Library/Fonts" out.mp4
```

## 行为差异

- 已移除 `--doctor`
- 已移除“检测字幕烧录参数后自动 fallback”
- 已移除“优先本地 ffmpeg”策略

## 调用方需要做的改造

1. 非硬烧录任务改为直接调用系统官方 `ffmpeg`。
2. 仅在明确需要硬烧录字幕时调用 `ffmpeg-burn-docker`。
3. 确保输入/输出路径位于当前目录（或其子目录）或 `/tmp` 下。
