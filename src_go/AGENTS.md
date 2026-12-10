# Go 规则

- 继承根 AGENTS.md；本目录保存 Go 源码，唯一 `go.mod` 与 `go.sum` 位于仓库根目录，不增加其他 Go 模块、`replace` 或 `go.work`。
- 保留现有 ConnectRPC v2 服务与 SDK 入口；协议源位于 `src_proto`，Go 生成文件统一维护在 `gen/`。
- gRPC Stage 上下文和拦截器类型解析由 `internal/utils/grpcctx` 与 `gen/extensions` 本地维护，不引用已删除的 `kk_go_kit/kk_grpc/interceptor`。
- 生成代码保留生成器原始输出，不手改；手写说明性注释使用中文。
- 配置和真实凭据不得提交或输出；测试不得触碰真实 etcd 数据。
- 修改手写代码后优先运行 `go test -run '^$' ./...` 验证编译，再按需要运行完整 `go test ./...` 与 `just lint`。
