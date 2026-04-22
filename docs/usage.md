# 使用说明

## 基本语法

```bash
ffmpeg-burn-docker [--fonts-dir <dir>] [ffmpeg 参数...]
```

- 脚本只解析自身参数 `--fonts-dir`
- 其余参数原样透传到容器内 FFmpeg

## 最常用迁移方式

如果你已有可用的 `ffmpeg` 硬烧录命令，通常只要把命令前缀改成：

- `ffmpeg` -> `ffmpeg-burn-docker`

## 英文字幕硬烧录示例（含样式）

```bash
ffmpeg-burn-docker -y \
  -i "example/example.mp4" \
  -vf "subtitles='example/example_en.srt':charenc=UTF-8:force_style='FontName=Helvetica,FontSize=16,Outline=1,Shadow=0,MarginV=8'" \
  -c:v libx264 -crf 18 -preset medium \
  -c:a copy \
  "example/example_en_out.mp4"
```

`force_style` 常用参数：

- `FontName`：字体名
- `FontSize`：字号
- `MarginV`：距离底部的垂直边距，数值越小越靠下，数值越大越靠上
- `Outline`：描边宽度
- `Shadow`：阴影

位置微调建议：

- 稍微下移：`MarginV=20`
- 明显下移：`MarginV=10`
- 更贴底：`MarginV=5`

可读性建议：

- `Outline=1`：亮背景下更稳
- `Shadow=0`：更干净；需要更强可读性可试 `Shadow=1`

## 4K 视频字号建议

在 3840x2160 视频里，`FontSize=16` 常常偏小。
常见舒适区可从 `28-42` 开始试。

## 中文字幕硬烧录关键点

必须同时满足：

1. 字幕编码正确（建议 UTF-8）
2. `libass` 可访问包含中文字形的字体

示例（使用 `~/fonts`，并显式挂载）：

```bash
ffmpeg-burn-docker --fonts-dir "$HOME/fonts" -y \
  -i "example/example.mp4" \
  -vf "subtitles='example/example.srt':charenc=UTF-8:fontsdir=$HOME/fonts:force_style='FontName=Noto Sans CJK SC,FontSize=16,Outline=2,Shadow=0,MarginV=8'" \
  -c:v libx264 -crf 18 -preset medium \
  -c:a copy \
  "example/example_zh_out.mp4"
```

如果你装的是思源黑体，`FontName` 可改为 `Source Han Sans`（以实际字体家族名为准）。

## 字体相关要点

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

## 字幕乱码与编码转换

如果字幕文件是 GBK 等非 UTF-8 编码，先转码：

```bash
iconv -f GBK -t UTF-8 example/example.srt > example/example_utf8.srt
```

## 缺字日志解释

出现以下日志：

```text
Glyph 0xXXXX not found
fontselect: failed to find any fallback with glyph ...
```

含义：容器内可见字体不含对应字形，且 fallback 失败。

优先排查：

- `--fonts-dir` 与 `fontsdir=` 是否一致
- 路径大小写是否一致（Linux 容器区分大小写，如 `Fonts` 和 `fonts` 不同）
- 该目录下是否有覆盖中文字符集的字体
- `FontName` 是否与字体真实家族名一致

## 软字幕（可开关）参考

如果你的目标是内嵌可选字幕，而不是烧录到画面，请使用软字幕流程：

```bash
ffmpeg -i "example/example.mp4" -i "example/example.srt" \
  -c:v copy -c:a copy -c:s mov_text \
  "example/example_softsub.mp4"
```

- MP4 常用 `mov_text`
- MKV 常用 `-c:s srt`

该流程不属于 `ffmpeg-burn-docker` 的职责范围，但常被混淆，故在此列出。

## 环境变量

- `BURN_FFMPEG_IMAGE`
  - 默认：`ghcr.io/linuxserver/ffmpeg:latest`
  - 作用：覆盖容器镜像
- `BURN_FONTS_DIR`
  - 默认：`$HOME/Library/Fonts`
  - 作用：默认字体挂载目录（等价于 `--fonts-dir`）
  - 可设为空字符串关闭默认字体目录挂载

## 容器挂载策略

固定挂载：

- `-v "$PWD:$PWD"`
- `-v /tmp:/tmp`
- `-v "<fonts_dir>:<fonts_dir>:ro"`（字体目录存在时）
- `-w "$PWD"`

## 常见错误

Docker 不可用：

```text
error: docker is required to run ffmpeg-burn-docker
```

显式字体目录不存在：

```text
error: fonts directory does not exist: <path>
```

## 职责边界

本项目只服务“硬烧录字幕”。

- 普通转码、压缩、提取音频：请直接使用官方 `ffmpeg`
- 自动分流/能力探测：应在调用方业务实现
