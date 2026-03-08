#!/bin/bash
set -e

echo "=== [1/4] Bootstrapping crosstool-ng ==="
cp -a /src/crosstool-ng /home/ctng/crosstool-ng-src
cd /home/ctng/crosstool-ng-src
./bootstrap

echo "=== [2/4] Building and installing crosstool-ng ==="
./configure --prefix=/home/ctng/ct-ng-install
make -j$(nproc)
make install

export PATH="/home/ctng/ct-ng-install/bin:$PATH"

echo "=== [3/4] Applying toolchain config ==="
mkdir -p /home/ctng/build
cd /home/ctng/build
cp /tmp/ct-ng.config .config
yes "" | ct-ng oldconfig

echo "=== [4/4] Building toolchain (this will take a while) ==="
ct-ng build.$(nproc)

echo ""
echo "=== Done! Toolchain installed to /home/ctng/x-tools/ ==="
