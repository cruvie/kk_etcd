# KK ETCD

[![Go Reference](https://pkg.go.dev/badge/github.com/cruvie/kk_etcd.svg)](https://pkg.go.dev/github.com/cruvie/kk_etcd)

A modern, easy-to-use client and web UI for `etcd`, providing a configuration center and service registration and discovery platform.

## Features

- [x] Configuration center
- [x] Service registration and discovery for HTTP and gRPC services
- [x] User management
- [x] Role management
- [x] Backup, restore, and snapshot management

## Screenshots

### Service management

![Service management](src_ui/lib/assets/images/ui.png)

### Key-value management

![Key-value management](src_ui/lib/assets/images/ui2.png)

## Repository Layout

```text
.
├── go.mod             # Single Go module: github.com/cruvie/kk_etcd
├── go.sum             # Go dependency checksums
├── src_go/            # Go server, SDK, and ConnectRPC v2 implementation
├── src_ui/            # Flutter client and generated Dart protocol code
├── src_proto/         # Shared protocol sources for Go and Flutter
├── src_image/         # Dockerfiles, Compose files, and image build scripts
├── example/           # Deployment example
└── justfile           # Workspace command entry point
```

## Quick Start

Install Just, Docker with Compose, Buildx, and the Flutter SDK. From the repository root, run:

```shell
git clone https://github.com/cruvie/kk_etcd.git
cd kk_etcd
just image up
```

This command builds the Flutter web client and the Go, Nginx, and etcd images. Open <http://localhost:2334> after startup.

To stop the local stack:

```shell
just image down
```

> **Warning:** Keep the client and server on compatible versions. They are released together, and version mismatches can cause unexpected behavior.

## Clients and Server

| Windows / macOS / Linux | Web                | Docker |
|-------------------------|--------------------|--------|
| Build from source       | Build from source  | Build locally |

- Flutter client: [`src_ui/`](src_ui)
- Go server and SDK: [`src_go/`](src_go)
- Docker images: [`src_image/`](src_image)

## Development Commands

```shell
just --list
just proto check
just proto generate
just go test
just go lint
just ui lint
just ui test
```

Modify protocols only in `src_proto/`. All protocol files use `edition = "2024"`. Generated Go and Dart code is written to `src_go/gen/` and `src_ui/lib/gen/`, respectively. The client and server communicate through ConnectRPC v2.

The Go server can also run directly when a local etcd instance is available:

```shell
just go run
```

The default server configuration is `src_go/internal/config/config.toml`. Pass `--config` or set `KK_ETCD_CONFIG` to use another file.

## SDK

```shell
go get github.com/cruvie/kk_etcd@latest
```

### Put and get YAML or JSON configuration

See [`src_go/kk_etcd/kv_test.go`](src_go/kk_etcd/kv_test.go) for examples of writing configuration to etcd and reading it back.

### Register an HTTP or gRPC service

See [`src_go/kk_etcd/server_test.go`](src_go/kk_etcd/server_test.go) for HTTP and gRPC service registration examples.

### Get a gRPC client from etcd

See [`GetGrpcClient`](src_go/kk_etcd/server.go) for resolving a healthy service and creating a gRPC client.

## Service Hub Design

### Server initialization

```mermaid
sequenceDiagram
    actor Server
    Server ->> ServiceHub: InitServiceHub
    ServiceHub ->> Etcd: List registered services
    Etcd -->> ServiceHub: Service registrations
    ServiceHub ->> DeadHub: putToDeadHub
    DeadHub ->> Checker: startNewCheck
```

### Register a service

```mermaid
sequenceDiagram
    actor Client
    Client ->> SerService: RegisterService
    SerService -->> SerService: Check
    SerService ->> Etcd: Put service registration
    Etcd -->> ServiceHub: Watch EventTypePut
    ServiceHub ->> DeadHub: putToDeadHub
    DeadHub ->> Checker: startNewCheck
```

### Deregister a service

```mermaid
sequenceDiagram
    actor Client
    Client ->> SerService: DeregisterService
    SerService ->> Etcd: Delete service registration
    Etcd -->> ServiceHub: Watch EventTypeDelete
    ServiceHub ->> DeadHub: delFromDeadHub
    ServiceHub ->> AliveHub: delFromAliveHub
    AliveHub ->> Etcd: putAliveHubToEtcd
    ServiceHub ->> Checker: stopCheck
```

### Health checks

```go
var runningCheck = make(map[string]*checkT)
```

```mermaid
sequenceDiagram
    ServiceHub ->> Checker: startNewCheck
    Checker ->> stopCheck: Stop any existing check
    stopCheck ->> stopCheck: Cancel context and remove the map entry
    Checker ->> Checker: Save the new check and cancel context
    loop Check each service using its own configuration
        Checker ->> Checker: checkGrpc or checkHttp
        alt Service is healthy
            Checker ->> ServerHub: update
            ServerHub ->> AliveHub: putToAliveHub if missing
            AliveHub ->> Etcd: putAliveHubToEtcd
            ServerHub ->> DeadHub: delFromDeadHub
        end
    end
```

### Resolve a gRPC connection

```mermaid
sequenceDiagram
    actor Client
    Client ->> kk_etcd: GetGrpcClient(serviceName)
    kk_etcd ->> SerService: GetServiceAddr(connType, serviceName)
    SerService ->> Etcd: getAliveHubFromEtcd
    loop Health check candidates
        SerService -->> SerService: Select a random alive service
        SerService -->> SerService: Check the connection
        SerService -->> kk_etcd: Return a healthy address
    end
    kk_etcd -->> kk_etcd: Build the gRPC client
    kk_etcd -->> Client: Return the connection and client
```

## Contributing

Pull requests and issues are welcome. Please include a clear description and reproduction steps for bug reports.

## Donation

This project is maintained in personal time. If it is useful to you, you can buy the maintainer a coffee.

| Alipay | WeChat |
|--------|--------|
| ![Alipay](src_ui/lib/assets/pay/alipay.png) | ![WeChat](src_ui/lib/assets/pay/wechat.png) |

## Thanks

This project is supported by [JetBrains](https://jb.gg/OpenSourceSupport).

![JetBrains logo](https://resources.jetbrains.com/storage/products/company/brand/logos/jetbrains.png)
