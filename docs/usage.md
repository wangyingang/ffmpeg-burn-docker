# 使用说明

## 基本语法

```bash
ffmpeg-burn-docker [--fonts-dir <dir>] [ffmpeg 原生参数...]
```

脚本只解析自身参数 `--fonts-dir`，其余参数会原样透传给容器内的 `ffmpeg`。

## 典型示例

硬烧录 `.srt` 字幕：

```bash
ffmpeg-burn-docker -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

硬烧录 `.ass` 字幕：

```bash
ffmpeg-burn-docker -i in.mp4 -vf "ass=sub.ass" out.mp4
```

指定镜像：

```bash
BURN_FFMPEG_IMAGE=ghcr.io/linuxserver/ffmpeg:latest \
ffmpeg-burn-docker -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

显式指定字体目录挂载：

```bash
ffmpeg-burn-docker --fonts-dir "$HOME/Library/Fonts" \
  -i in.mp4 \
  -vf "subtitles=sub.srt:fontsdir=$HOME/Library/Fonts" \
  out.mp4
```

## 环境变量

- `BURN_FFMPEG_IMAGE`
  - 默认值：`ghcr.io/linuxserver/ffmpeg:latest`
  - 作用：覆盖容器镜像
- `BURN_FONTS_DIR`
  - 默认值：`$HOME/Library/Fonts`
  - 作用：默认字体目录挂载路径（等价于脚本参数 `--fonts-dir`）
  - 说明：设为空字符串可关闭默认字体目录挂载

## 容器挂载策略

脚本固定挂载：

- `-v "$PWD:$PWD"`
- `-v /tmp:/tmp`
- `-v "<fonts_dir>:<fonts_dir>:ro"`（字体目录存在时自动挂载，默认 `~/Library/Fonts`）
- `-w "$PWD"`

这意味着输入/输出文件应位于当前目录（或其子目录）或 `/tmp` 下；字幕字体可来自挂载的字体目录。

## 错误与排查

Docker 未安装或不可用时，脚本会直接报错并退出：

```text
error: docker is required to run ffmpeg-burn-docker
```

若出现以下错误：

```text
groupmod: Permission denied.
usermod: Permission denied.
s6-applyuidgid: fatal: unable to set supplementary group list
```

说明你在使用 `linuxserver/ffmpeg` 镜像时以错误方式强制了容器用户。`ffmpeg-burn-docker` 已改为通过 `PUID/PGID` 传递用户信息，避免该问题。

若显式指定了不存在的字体目录（`--fonts-dir` 或 `BURN_FONTS_DIR`），脚本会报错并退出：

```text
error: fonts directory does not exist: <path>
```

若你要使用系统字体，推荐直接使用默认值或显式指定：

```bash
ffmpeg-burn-docker --fonts-dir "$HOME/Library/Fonts" ...
```

## 职责边界

这个脚本只服务硬烧录字幕场景。

- 需要普通转码：直接用官方 `ffmpeg`
- 需要自动分流或能力探测：请在调用方业务代码实现，不在本项目内实现
