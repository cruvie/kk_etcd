# 镜像规则

- 继承根 AGENTS.md；本目录集中维护 Dockerfile、Compose、镜像构建脚本和发布说明。
- 镜像构建上下文统一为仓库根目录，路径引用必须从仓库根目录出发。
- 不在镜像中写入真实凭据；示例配置只使用本地开发默认值。
- 修改后至少运行 `docker compose -f src_image/compose/docker-compose.yml config`，必要时执行 `just image up` 验证启动。
