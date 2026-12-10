# Project Organization Rules

## Project Boundaries

- The repository is divided into `src_go`, `src_ui`, `src_proto`, and `src_image`; the root `example/` directory provides deployment examples.
- `src_go` contains the existing Go server source. The only `go.mod` and `go.sum` files are at the repository root, and the module path is `github.com/cruvie/kk_etcd`.
- `src_ui` contains the existing Flutter client. Package configuration and platform projects stay in this directory.
- `src_proto` contains protocol sources shared by Go and Flutter. All protocol files use `edition = "2024"`. Generated Go and Dart code is written to `src_go/gen` and `src_ui/lib/gen`, respectively.
- `src_image` contains Dockerfiles, Compose files, and local image build scripts.
- Generated Dart protocol code belongs to the `kk_etcd` Flutter package and is imported through `package:kk_etcd/gen/...`.
- The root `.github/workflows` directory contains only workflow entry points that GitHub must discover; image definitions still reference `src_image`.
- The root contains workspace entry points, documentation, shared repository rules, and the only Go module definition. Do not add a root-level Flutter project.
- The root `README.md` is the only README file. Put subproject operational details and rules in the nearest `AGENTS.md` instead of adding more README files.

## Local Builds

- All documented application startup and deployment paths must build the Go server and Flutter web images from this repository.
- Do not add Docker Hub links, registry-published KK ETCD image tags, pull instructions, or other guidance that encourages using remote application images.
- Use `just image up` for the normal local stack and `just image down` to stop it. The UI image consumes the host-built `src_ui/build/web` output.
- Third-party runtime and build dependencies in Dockerfiles may use their official public base images, but the final `kk-etcd-go` and `kk-etcd-ui` application images must always be built locally with local-only tags.

## Change Principles

- Do not make unrelated changes to existing business code or interface behavior. After directory migrations, preserve imports, field numbers, Connect service paths, and build entry points.
- Write new explanatory comments in English. Keep generated code exactly as emitted by the generator; do not edit it manually.
- Do not keep migration backups, duplicate project entry points, or temporary scaffolding.
- Dangerous operations still require explicit confirmation. Tests must not touch real etcd data.

## Validation

- After Go changes, run `just go test`; run `just go lint` when necessary.
- After Flutter changes, run `just ui lint` and `just ui test`.
- After protocol changes, run `just proto check`; run `just proto generate` when generated code must be updated.
- After image or Compose changes, run `docker compose -f src_image/compose/docker-compose.yml config` and `docker compose -f example/docker-compose.yml config`.
