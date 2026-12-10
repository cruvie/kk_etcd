# Protocol Rules

- Inherit the root `AGENTS.md`. This directory contains protocol sources shared by the Go server and Flutter client.
- All protocol files use `edition = "2024"` and are organized under `models/`, `services/`, and `extensions/`. Do not restore a vendor directory.
- Preserve existing field numbers to avoid breaking the established gRPC wire protocol. Use snake_case for fields and `export message` for RPC requests and responses.
- Write hand-written protocol comments in English. Keep generated code exactly as emitted by the generator and do not edit generated files manually.
- Generated output is written to `src_go/gen` and `src_ui/lib/gen`. After changing protocols, run `just proto generate`.
