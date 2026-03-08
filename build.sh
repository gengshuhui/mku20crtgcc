#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CTNG_SRC="/home/gsh/dev/ctn/crosstool-ng"
TARGET="x86_64-ubuntu20-linux-gnu"

mkdir -p "${SCRIPT_DIR}/dl"
mkdir -p "${SCRIPT_DIR}/toolchain"

echo "=== Building Docker image ==="
sudo docker build -t ctng-builder "${SCRIPT_DIR}"

echo ""
echo "=== Running toolchain build in container ==="
sudo docker run --rm \
    -v "${CTNG_SRC}:/src/crosstool-ng:ro" \
    -v "${SCRIPT_DIR}/ct-ng.config:/tmp/ct-ng.config:ro" \
    -v "${SCRIPT_DIR}/dl:/home/ctng/dl" \
    -v "${SCRIPT_DIR}/toolchain:/home/ctng/x-tools" \
    ctng-builder

echo ""
echo "=== Build complete! ==="
echo "Toolchain: ${SCRIPT_DIR}/toolchain/${TARGET}/bin/"
echo ""
echo "Usage:"
echo "  export PATH=\"${SCRIPT_DIR}/toolchain/${TARGET}/bin:\$PATH\""
echo "  ${TARGET}-gcc -o myprog myprog.c"
echo ""
echo "Verify glibc dependency of compiled binary:"
echo "  objdump -p myprog | grep GLIBC"
