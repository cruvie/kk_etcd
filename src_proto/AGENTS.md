# Proto 规则

- 继承根 AGENTS.md，本目录集中维护 Go 服务端与 Flutter 客户端共用的协议源。
- 协议统一使用 `edition = "2024"`；按 `models/`、`services/`、`extensions/` 组织，不恢复 vendor 目录。
- 保留现有字段编号，避免破坏既有 gRPC 线协议；字段使用 snake_case，RPC 请求/响应使用 `export message`。
- 手写协议说明使用中文；生成代码保留原始输出，不手改生成文件。
- 生成结果分别写入 `src_go/gen` 与 `src_ui/lib/gen`，修改协议后运行 `just generate`。
