# Image Rules

- Inherit the root `AGENTS.md`. This directory contains Dockerfiles, Compose files, and local image build scripts for the Go server and Flutter web client.
- The image build context is always the repository root, so all paths must be resolved from the repository root.
- Never embed real credentials in images. Example configuration may use local development defaults only.
- Build application images locally with `just image build-go` and `just image build-ui`; use `just image up` and `just image down` for the local stack.
- The UI image copies the host-generated `src_ui/build/web` output. Run the Flutter web build before building the UI image; `just image build-ui` and `just image up` handle this ordering.
- Use only local application image tags such as `kk-etcd-go:local` and `kk-etcd-ui:local`. Do not document or default to Docker Hub or registry-published KK ETCD images, and do not add push-oriented release instructions.
- After changes, at minimum run `docker compose -f src_image/compose/docker-compose.yml config`; run `just image up` when startup verification is needed.
