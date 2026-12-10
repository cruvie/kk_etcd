set shell := ["zsh", "-cu"]

# 子项目命令由各自 justfile 维护，根目录只做工作区入口。
mod go "src_go/justfile"
mod proto "src_proto/justfile"
mod ui "src_ui/justfile"
mod image "src_image/justfile"

default:
    @just --list
