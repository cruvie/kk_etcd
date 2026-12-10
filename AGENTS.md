# 项目组织规则

## 项目边界

- 仓库按 `src_go`、`src_ui`、`src_proto`、`src_image` 四区组织，根目录 `example/` 提供部署示例。
- `src_go` 保留现有 Go 服务端源码，唯一 `go.mod` 与 `go.sum` 位于仓库根目录，模块路径为 `github.com/cruvie/kk_etcd`。
- `src_ui` 保留现有 Flutter 客户端实现，包配置和平台工程都放在该目录内。
- `src_proto` 集中存放 Go 与 Flutter 共用的协议源；统一使用 `edition = "2024"`，生成的 Go / Dart 代码分别写入 `src_go/gen` 与 `src_ui/lib/gen`。
- `src_image` 集中维护 Dockerfile、Compose、镜像构建脚本和发布说明。
- 生成的 Dart 协议代码位于 `src_ui/lib/gen`，属于 Flutter 包 `kk_etcd_ui`，通过 `package:kk_etcd_ui/gen/...` 引用。
- 根目录 `.github/workflows` 只保留 GitHub 必须发现的工作流入口，镜像定义仍引用 `src_image`。
- 根目录负责工作区入口、文档、通用仓库规则和唯一 Go 模块定义，不新增根级 Flutter 工程。

## 修改原则

- 原有业务代码和接口行为不做无关改写；目录迁移后保持导入、字段编号、Connect 服务路径和构建入口兼容。
- 新写说明性注释使用中文；生成代码保持生成器原始输出，不手改。
- 不保留迁移备份、重复工程入口或临时脚手架。
- 危险操作仍需二次确认；测试不得触碰真实 etcd 数据。

## 验证

- Go 改动后运行 `just go test`，必要时运行 `just go lint`。
- Flutter 改动后运行 `just ui lint` 和 `just ui test`。
- Proto 改动后运行 `just proto check`；需要生成代码时运行 `just proto generate`。
