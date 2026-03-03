# 安装指南

## 前置条件

- 已安装 Docker，并可正常执行 `docker run`
- 本机可执行 `make`

## 安装

在仓库根目录执行：

```bash
make install
```

默认安装到：`~/bin/ffmpeg-burn-docker`

建议确认 `~/bin` 已在 `PATH` 中。

## 卸载

```bash
make uninstall
```

## 安装后验证

```bash
command -v ffmpeg-burn-docker
ffmpeg-burn-docker -version
```

说明：第二条命令会实际拉起 Docker 容器执行 `ffmpeg -version`。
