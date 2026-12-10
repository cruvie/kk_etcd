# KK ETCD

基于 etcd 的配置中心、服务注册发现与 Web 管理界面。仓库按 Go、Flutter、协议源和容器镜像分区维护。

```text
.
├── go.mod       # 唯一 Go 模块，module github.com/cruvie/kk_etcd
├── go.sum       # Go 依赖锁定
├── src_go/      # Go 服务端、SDK 与 ConnectRPC v2 实现
├── src_ui/      # Flutter 客户端、平台工程和本地生成的 Dart 协议代码
├── src_proto/   # Go / Flutter 共用的唯一协议源
├── src_image/   # Dockerfile、Compose 和镜像构建脚本
├── example/     # 使用发布镜像的部署示例
├── doc/         # 跨子项目文档
└── scripts/     # 工作区脚本
```

## 本地启动

需要安装 Just、Docker（含 Compose）、Buildx 和 Flutter SDK：

```shell
just image up
```

启动完成后访问 <http://localhost:2334>。命令会先编译 Flutter Web，再构建 Go、Nginx 和 etcd 镜像。

停止服务：

```shell
just image down
```

## 开发命令

```shell
just --list
just proto check
just proto generate
just go test
just go lint
just ui lint
just ui test
```

协议只在 `src_proto/` 修改，统一使用 `edition = "2024"`。生成结果分别写入 `src_go/gen/` 与 `src_ui/lib/gen/`；Go 与 Flutter 均通过 ConnectRPC v2 通信，不再使用 `improbable-eng/grpc-web`。

## 仅运行服务端子项目

先确保本地 etcd 可访问，然后执行：

```shell
just go run
```

默认配置位于 `src_go/internal/config/config.yml`，也可以通过 `--config` 或 `KK_ETCD_CONFIG` 指定其他文件。
