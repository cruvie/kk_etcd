# syntax=docker/dockerfile:1.7

ARG GOVERSION=1.27.0
FROM golang:${GOVERSION} AS build

WORKDIR /workspace
ENV CGO_ENABLED=0
ENV GOPROXY=https://goproxy.cn,direct

COPY go.mod go.sum ./
COPY src_go/ ./src_go/
RUN go build -trimpath -ldflags='-s -w' -o /out/kk-etcd ./src_go/main

# Reuse etcdutl from the official etcd image for snapshot and restore operations.
FROM quay.io/coreos/etcd:v3.6.0 AS etcd

FROM alpine:3.22

RUN apk add --no-cache ca-certificates tzdata

WORKDIR /app/src_go
COPY --from=build /out/kk-etcd /usr/local/bin/kk-etcd
COPY --from=etcd /usr/local/bin/etcdutl /usr/local/bin/etcdutl
COPY src_go/internal/config/config.toml /app/src_go/internal/config/config.toml

EXPOSE 2333 2444

ENTRYPOINT ["kk-etcd"]
