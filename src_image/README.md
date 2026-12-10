# 容器镜像

本目录集中维护服务端、Flutter Web 的镜像定义、Compose 编排和发布脚本。

```text
src_image/
├── go/          # Go 服务端镜像与多平台二进制脚本
├── ui/          # Flutter Web 构建及 Nginx 镜像
└── compose/     # 本地 etcd + 服务端 + Web 编排
```

## 本地启动

需要安装 Just、Docker（含 Compose）、Buildx 和 Flutter SDK。在仓库根目录执行：

```shell
just image up
```

启动后访问 <http://localhost:2334>。UI 镜像使用宿主机生成的 `src_ui/build/web`，避免在容器内重复下载大型 Flutter 基础镜像。

停止服务：

```shell
just image down
```

## 单独构建

```shell
just image build-go
just image build-ui
```

镜像构建上下文始终是仓库根目录，因此可以直接引用 `src_go/`、`src_ui/` 和 `src_image/`。
