# ffmpeg-burn-docker

一个极简脚本项目：只做一件事，使用 Docker 容器调用支持硬烧录字幕的 FFmpeg。

## 项目定位

- 本项目只负责：`ffmpeg-burn-docker`（Docker 中执行 FFmpeg）
- 本项目不负责：
  - 自动判断是否需要硬烧录字幕
  - 本地 `ffmpeg` 与 Docker 之间的自动切换
  - 普通转码任务分流

如果不是硬烧录字幕场景，请直接使用你系统里的官方 `ffmpeg`。

注意：脚本默认会尝试挂载 `~/Library/Fonts`（若目录存在），你也可以通过 `--fonts-dir` 或 `BURN_FONTS_DIR` 指定字体目录。

## 快速开始

```bash
make install

# 示例：硬烧录字幕
ffmpeg-burn-docker -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

详细文档：

- [安装文档](docs/install.md)
- [使用文档](docs/usage.md)
- [迁移文档](docs/migration.md)

## 开发检查

```bash
make ci
```

该命令会执行脚本语法检查、Markdown 本地链接检查、Docker 健康检查；同样检查已配置在 GitHub Actions 中。
Docker 健康检查会断言容器内 `ffmpeg` 存在 `subtitles` 与 `ass` filter，防止镜像升级导致字幕能力回归。

说明：`make ci` 现在要求 Docker daemon 处于可用状态。

## English Summary

`ffmpeg-burn-docker` is a minimal wrapper that always runs FFmpeg inside Docker.
It is designed for subtitle burn-in workflows only.
For all non-burn-in tasks, call your official local `ffmpeg` directly.
