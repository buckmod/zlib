#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
compiler=${1:-clang}
root=$PWD
work=$(mktemp -d)
cleanup() {
    (cd "$work" && "$root/buck2" kill) >/dev/null 2>&1 || true
    rm -rf "$work"
}
trap cleanup EXIT

mkdir -p "$work/vendor/port"
tar --exclude=.git --exclude=buck-out --exclude=.buckconfig.local -cf - . |
    tar -xf - -C "$work/vendor/port"
cp -r .buckconfig toolchains tests/consumer.cc "$work/"
cd "$work"
cat > MODULE.bzl <<'MODULE'
module("consumer", deps = {"dep": local("vendor/port", package = "buckmod/zlib")})
MODULE
cat > BUCK <<'BUCK'
[
    cxx_test(
        name = style,
        srcs = ["consumer.cc"],
        deps = ["dep//:zlib"],
        link_style = style,
    )
    for style in ["static", "shared"]
]
BUCK
"$root/buck2" mod resolve
"$root/buck2" mod check
"$root/buck2" test //:static //:shared -c "cxx.compiler=$compiler" -j "${JOBS:-8}"
