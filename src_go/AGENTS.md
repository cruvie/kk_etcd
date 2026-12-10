# Go Rules

- Inherit the root `AGENTS.md`. This directory contains Go source code. The only `go.mod` and `go.sum` files are at the repository root; do not add other Go modules, `replace` directives, or a `go.work` file.
- Preserve the existing ConnectRPC v2 services and SDK entry points. Protocol sources are in `src_proto`, and generated Go files are maintained in `gen/`.
- gRPC Stage context and interceptor type resolution are maintained locally in `internal/utils/grpcctx` and `gen/extensions`. Do not reintroduce `kk_go_kit/kk_grpc/interceptor`.
- Keep generated code exactly as emitted by the generator and do not edit it manually. Write hand-written explanatory comments in English.
- Do not commit or print configuration secrets or real credentials. Tests must not touch real etcd data.
- After changing hand-written code, first run `go test -run '^$' ./...` to verify compilation, then run the full `go test ./...` and `just lint` as needed.
- Run the server from the repository root with `just go run`. By default it reads `src_go/internal/config/config.toml`; use `go run ./main --config /path/to/config.toml` or set `KK_ETCD_CONFIG=/path/to/config.toml` when starting from this directory with a different file.
- Code in `internal/service_housekeeper` must use `internal_client.GlobalStage` only.
