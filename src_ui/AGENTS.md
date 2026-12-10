# Flutter 规则

- 继承根 AGENTS.md；本目录保留现有 Flutter 客户端、Riverpod 状态逻辑、ConnectRPC 请求和平台工程。
- 不把 Flutter 改写成其他前端框架；目录迁移后保持包名、导入路径和业务行为不变。
- 说明性注释使用中文；Riverpod 和本地化生成文件保持生成器原始输出。
- 协议源位于 `src_proto`，生成后的 Dart 协议模型与 Connect 客户端写入本包 `lib/gen/`，以 `package:kk_etcd/gen/...` 引用。
- 修改后运行 `just lint`、`just test`；Web 构建使用 `just build-web`。
