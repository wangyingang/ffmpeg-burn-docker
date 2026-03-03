# 迁移指南

## 从 ffmpeg-smart 迁移

`ffmpeg-smart` 已移除，统一改为 `ffmpeg-burn-docker`。

行为变化：

- 不再自动判断字幕烧录场景
- 不再本地/容器自动切换
- 仅执行 Docker 中的 FFmpeg

命令替换：

```bash
# 旧
ffmpeg-smart -i "example/example.mp4" -vf "subtitles=example/example.srt" "example/example_out.mp4"

# 新
ffmpeg-burn-docker -i "example/example.mp4" -vf "subtitles=example/example.srt" "example/example_out.mp4"
```

## 从直接 ffmpeg 命令迁移到硬烧录脚本

若你原来已经有硬烧录命令，通常只需要替换命令前缀：

- `ffmpeg` -> `ffmpeg-burn-docker`

示例：

```bash
# 原命令
ffmpeg -y -i "example/example.mp4" -vf "subtitles=example/example.srt" -c:v libx264 "example/example_out.mp4"

# 迁移后
ffmpeg-burn-docker -y -i "example/example.mp4" -vf "subtitles=example/example.srt" -c:v libx264 "example/example_out.mp4"
```

## 环境变量迁移

已移除：

- `SMART_FFMPEG_LOCAL`
- `SMART_FFMPEG_BACKEND`
- `SMART_FFMPEG_IMAGE`

新增：

- `BURN_FFMPEG_IMAGE`
- `BURN_FONTS_DIR`（默认 `~/Library/Fonts`，设为空可关闭默认字体挂载）

## 字体相关迁移要点

如果你命令里用了 `fontsdir=`，请保证：

1. `--fonts-dir`（或 `BURN_FONTS_DIR`）与 `fontsdir=` 指向同一路径
2. 路径大小写完全一致
3. `FontName` 与字体真实家族名一致

示例：

```bash
ffmpeg-burn-docker --fonts-dir "$HOME/fonts" \
  -i "example/example.mp4" \
  -vf "subtitles=example/example.srt:charenc=UTF-8:fontsdir=$HOME/fonts:force_style='FontName=Noto Sans CJK SC,FontSize=16,Outline=2,Shadow=0,MarginV=8'" \
  "example/example_zh_out.mp4"
```

## 调用方改造建议

1. 非硬烧录任务改为直接调用系统官方 `ffmpeg`
2. 仅在明确需要硬烧录字幕时调用 `ffmpeg-burn-docker`
3. 确保输入/输出路径在当前目录（或其子目录）或 `/tmp`
