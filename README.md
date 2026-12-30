# zlib

This Buckmod port fetches [the upstream archive](https://codeload.github.com/madler/zlib/tar.gz/refs/tags/v1.4) by SHA-256 and
uses the consuming project's C/C++ toolchain. Add `zlib//:zlib`
to the target's `deps`.

For a local checkout under `vendor/zlib`, add this entry to `deps` in
the root `MODULE.bzl` and run `./buck2 mod resolve`.

```python
"zlib": local("vendor/zlib", package = "buckmod/zlib"),
```

Once the package is published, use the Registry directly.

```sh
./buckmod add buckmod/zlib@1.4.0.1 --yes
```

## zlib 1.4

The library exports `zlib.h` and `zconf.h` and supports the gzip file API and
large-file entry points on Linux. The port normalizes upstream 1.4 to
`1.4.0` before adding the revision. The shared library uses `libz.so.1`.

The tests run upstream `infcover`, the compression and gzip checks from
`test/example.c`, and a pipe round trip through `test/minigzip.c`.

## Development

On Linux install DotSlash, Clang or GCC with its C++ driver, binutils,
tar and gzip. Run the tests from the repository root. Replace `clang` with
`gcc` to use GCC.

```sh
./buck2 mod check
./buck2 test //tests: -c cxx.compiler=clang
tests/consumer.sh clang
```

The consumer test imports this checkout in a separate workspace under
the alias `dep` and builds the C++ probe with static and shared linkage.
