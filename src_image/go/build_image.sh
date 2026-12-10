#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
platform="${PLATFORM:-linux/amd64}"
tag="${TAG:-local}"
image="${IMAGE:-kk-etcd-go:${tag}}"

args=(
  buildx build
  --platform "${platform}"
  --build-arg "GOVERSION=${GOVERSION:-1.27.0}"
  -t "${image}"
  -f "${root_dir}/src_image/go/Dockerfile"
)

if [[ "${platform}" != *,* ]]; then
  args+=(--load)
fi

docker "${args[@]}" "${root_dir}"
