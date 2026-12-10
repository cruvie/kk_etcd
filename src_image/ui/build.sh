#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
platform="${PLATFORM:-linux/amd64}"
tag="${TAG:-local}"
image="${IMAGE:-cruvie/kk_etcd_ui:${tag}}"

(
  cd "${root_dir}/src_ui"
  flutter pub get
  flutter build web --release
)

args=(
  buildx build
  --platform "${platform}"
  -t "${image}"
  -f "${root_dir}/src_image/ui/Dockerfile"
)

if [[ "${PUSH:-false}" == "true" ]]; then
  args+=(--push)
elif [[ "${platform}" != *,* ]]; then
  args+=(--load)
fi

docker "${args[@]}" "${root_dir}"
