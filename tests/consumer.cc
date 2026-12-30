#include <zlib.h>
#include <cstring>

int main() {
    const Bytef input[] = "Buck2";
    Bytef encoded[128], output[sizeof input];
    uLongf size = sizeof encoded, length = sizeof output;
    return std::strcmp(ZLIB_VERSION, zlibVersion()) ||
           compress(encoded, &size, input, sizeof input) != Z_OK ||
           uncompress(output, &length, encoded, size) != Z_OK ||
           length != sizeof input || std::memcmp(input, output, length);
}
