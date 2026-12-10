# Go 服务端

本目录包含 ConnectRPC v2 服务端、SDK、服务注册发现和管理能力；唯一 Go 模块定义位于仓库根目录，模块路径为 `github.com/cruvie/kk_etcd`。

## 开发

```shell
just go test
just go lint
just go run
```

默认读取 `internal/config/config.yml`。也可以使用：

```shell
go run ./main --config /path/to/config.yml
KK_ETCD_CONFIG=/path/to/config.yml go run ./main
```

协议源位于 `../src_proto`，生成后的 Go 文件统一保存在 `gen/`。不要手动修改 `*.pb.go`。
