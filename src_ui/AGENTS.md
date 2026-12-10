# Flutter Rules

- Inherit the root `AGENTS.md`. This directory contains the existing Flutter client, Riverpod state logic, ConnectRPC requests, and platform projects.
- Do not replace Flutter with another frontend framework. Preserve the package name, import paths, and business behavior after directory migrations.
- Write explanatory comments in English. Keep Riverpod and localization generated files exactly as emitted by their generators.
- Protocol sources are in `src_proto`. Generated Dart protocol models and Connect clients are written to this package's `lib/gen/` directory and imported through `package:kk_etcd/gen/...`.
- After changes, run `just ui lint` and `just ui test` from the repository root. Use `just ui build-web` for web builds.
- Common local commands are `just ui pub-get`, `just ui run`, `just ui build-web`, and `just ui fix`. Protocol changes still require `just proto generate` from the repository root.
