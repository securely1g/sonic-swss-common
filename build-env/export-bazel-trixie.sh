#!/usr/bin/env bash
# Run from the repository root. Additional arguments select the Bazel configuration.
set -euo pipefail

dest=${1:?usage: export-bazel-trixie.sh DIRECTORY [BAZEL_BUILD_FLAGS...]}
shift

bazel build "$@" \
    //:runtime_packages.json \
    //dist:libswsscommon_sdk \
    //dist:libswsscommon_pkg //dist:libswsscommon_pkg.debug_symbols \
    //dist:sonic-db-cli_pkg //dist:sonic-db-cli_pkg.debug_symbols \
    //pyext:swsscommon_pkg //pyext:swsscommon_pkg.debug_symbols \
    //goext:swsscommon_go_gen

mkdir -p "$dest/go-bindings"
cp bazel-bin/runtime_packages.json \
    bazel-bin/dist/libswsscommon_sdk.tar \
    bazel-bin/dist/libswsscommon_pkg{,.debug_symbols}.tar \
    bazel-bin/dist/sonic-db-cli_pkg{,.debug_symbols}.tar \
    bazel-bin/pyext/swsscommon_pkg.tar.gz \
    bazel-bin/pyext/swsscommon_pkg.debug_symbols.tar \
    "$dest/"
cp bazel-bin/goext/{swsscommon.go,swsscommon_wrap.cxx,swsscommon_wrap.h} "$dest/go-bindings/"
