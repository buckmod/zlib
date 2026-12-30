http_archive(
    name = "source",
    urls = ["https://codeload.github.com/madler/zlib/tar.gz/refs/tags/v1.4"],
    sha256 = "4331355048e286908260fdbeaa0b8cf75ceaf2907c75855a093a6487c7032aaa",
    strip_prefix = "zlib-1.4",
    type = "tar.gz",
    sub_targets = {
        "lib": [
            "adler32.c",
            "compress.c",
            "crc32.c",
            "deflate.c",
            "gzclose.c",
            "gzlib.c",
            "gzread.c",
            "gzwrite.c",
            "infback.c",
            "inffast.c",
            "inflate.c",
            "inftrees.c",
            "trees.c",
            "uncompr.c",
            "zutil.c",
        ],
        "zlib.h": ["zlib.h"],
        "zconf.h": ["zconf.h"],
        "test/example.c": ["test/example.c"],
        "test/infcover.c": ["test/infcover.c"],
        "test/minigzip.c": ["test/minigzip.c"],
    },
    visibility = ["//tests:"],
)

prebuilt_cxx_library(
    name = "internal",
    header_only = True,
    header_dirs = [":source"],
    visibility = ["//tests:"],
)

cxx_library(
    name = "zlib",
    srcs = [":source[lib]"],
    deps = [":internal"],
    header_namespace = "",
    exported_headers = {
        "zconf.h": ":source[zconf.h]",
        "zlib.h": ":source[zlib.h]",
    },
    preprocessor_flags = ["-DZLIB_BUILD", "-DHAVE_HIDDEN", "-D_LARGEFILE64_SOURCE=1"],
    soname = "libz.so.1",
    visibility = ["PUBLIC"],
)
