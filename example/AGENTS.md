# Example Deployment Rules

- Inherit the root `AGENTS.md`. This directory contains a local deployment example for etcd, the Go server, and the Flutter web client.
- Build the application images from this repository before starting the example. From the repository root, run `just image build`, then run `docker compose -f example/docker-compose.yml up -d --no-build`.
- Open <http://localhost:2334> after startup and stop the stack with `docker compose -f example/docker-compose.yml down`.
- Never reference published KK ETCD application images in this example. The Go server and web client must use local `build:` definitions and local-only image tags.
