# 部署示例

本目录用于直接运行已发布镜像，包含 etcd、Go 服务端和 Flutter Web 客户端。

```shell
cd example
docker compose up -d
```

启动后访问 <http://localhost:2334>。

如果要验证本地源码构建，请使用仓库根目录的 `just image up`。
