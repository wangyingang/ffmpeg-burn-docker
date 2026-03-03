# ffmpeg-burn-docker

一个单职责脚本：只负责通过 Docker 调用支持字幕硬烧录能力的 FFmpeg。

## 背景与策略

在这个项目的目标使用场景里，官方安装的 FFmpeg 主要用于常规任务（压缩、转码、音频提取）。
字幕硬烧录依赖 `libass/subtitles` 相关能力，不同发行版本可能缺失或行为不一致。

因此采用分层策略：

- 常规任务：直接使用本机官方 `ffmpeg`
- 硬烧录任务：使用 `ffmpeg-burn-docker`

这能降低本机环境维护成本，同时把字幕烧录能力固定在容器链路上。

## 快速开始

```bash
make install

# 只要是字幕硬烧录，把命令前缀从 ffmpeg 改为 ffmpeg-burn-docker
ffmpeg-burn-docker -i "example/example.mp4" -vf "subtitles=example/example.srt" "example/example_out.mp4"
```

## 字体目录说明

脚本默认会尝试挂载 `~/Library/Fonts`（目录存在时）。
你也可以通过 `--fonts-dir` 或 `BURN_FONTS_DIR` 指定挂载目录。

硬烧录时请保证 `--fonts-dir` 和滤镜里的 `fontsdir=` 是同一路径。

## 文档索引

- [安装文档](docs/install.md)
- [使用文档](docs/usage.md)
- [迁移文档](docs/migration.md)

## 开发检查

```bash
make ci
```

包含：

- 脚本语法检查
- Markdown 本地链接检查
- Docker 健康检查（运行链路 + `subtitles/ass` filter 断言）

说明：`make ci` 需要 Docker daemon 可用。

## English Summary

`ffmpeg-burn-docker` is a single-purpose wrapper for subtitle burn-in.
Use local official `ffmpeg` for normal media tasks, and use this wrapper only when you need hard subtitles.
