# ffmpeg-smart-backend

A low-maintenance wrapper for using official Homebrew `ffmpeg` by default, with automatic Docker fallback only when subtitle burn-in (`subtitles`/`ass`) is requested and local ffmpeg lacks libass filters.

## Why

If you want:
- stable day-to-day usage with `homebrew/core/ffmpeg`
- subtitle burn support when needed
- no long-term maintenance of a custom tap ffmpeg build

this wrapper gives you that split automatically.

## Install

```bash
cd ~/Development/Working/ffmpeg-smart-backend
make install
```

This installs `~/bin/ffmpeg-smart`.

## Usage

```bash
# normal video tasks: local ffmpeg
ffmpeg-smart -i in.mp4 -c:v libx265 out.mp4

# subtitle burn-in: auto fallback to docker if local lacks libass
ffmpeg-smart -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

## Doctor

```bash
ffmpeg-smart --doctor
```

## Configuration

Environment variables:

- `SMART_FFMPEG_LOCAL` (default: `ffmpeg`)
- `SMART_FFMPEG_BACKEND` (`auto` | `local` | `docker`, default: `auto`)
- `SMART_FFMPEG_IMAGE` (default: `ghcr.io/linuxserver/ffmpeg:latest`)

Examples:

```bash
# force local only
SMART_FFMPEG_BACKEND=local ffmpeg-smart -i in.mp4 out.mp4

# force docker backend
SMART_FFMPEG_BACKEND=docker ffmpeg-smart -i in.mp4 -vf "subtitles=sub.srt" out.mp4
```

## Notes

- Docker fallback mounts `/Users`, `/tmp`, and current working directory.
- If your media path is outside these roots, run from a directory where inputs/outputs are reachable via mounted paths.
