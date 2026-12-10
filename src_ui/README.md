# Flutter 客户端

本目录包含 Flutter Web、桌面和移动端工程。ConnectRPC v2 客户端与协议模型由 `src_proto` 生成到本包 `lib/gen`，以 `package:kk_etcd/gen/...` 引用。

```shell
just ui pub-get
just ui lint
just ui test
just ui run
just ui build-web
```

修改协议后，回到仓库根目录执行 `just proto generate`。
