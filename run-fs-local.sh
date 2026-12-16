#!/bin/bash

export RUST_LOG=info
export LIPL_STORAGE_REPO_TYPE=fs
export LIPL_STORAGE_FS_DIR="./data/"
export WWW_ROOT="/home/paul/Code/dart/lipl-control/packages/app/build/web"
export LIPL_USERNAME=$(oo7-cli lookup --secret-only project=lipl key=username)
export LIPL_PASSWORD=$(oo7-cli lookup --secret-only project=lipl key=password)

./target/x86_64-unknown-linux-musl/release/lipl-storage-server
