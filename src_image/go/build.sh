#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
output_dir="${root_dir}/src_image/dist"

mkdir -p "${output_dir}"
cd "${root_dir}"

for target in \
  linux/amd64 \
  linux/arm64 \
  darwin/amd64 \
  darwin/arm64 \
  windows/amd64 \
  windows/arm64; do
  goos="${target%/*}"
  goarch="${target#*/}"
  suffix=""
  if [[ "${goos}" == "windows" ]]; then
    suffix=".exe"
  fi

  echo "build ${goos}/${goarch}"
  CGO_ENABLED=0 GOOS="${goos}" GOARCH="${goarch}" \
    go build -trimpath -o "${output_dir}/kk-etcd-${goos}-${goarch}${suffix}" ./src_go/main
done
