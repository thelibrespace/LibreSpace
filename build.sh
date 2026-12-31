#!/usr/bin/env bash
# Builds BusyBox and utils.
mkdir -p librespace
mkdir -p librespace/bin
mkdir -p librespace/etc

cd external/busybox
make defconfig
scripts/config --disable TC
scripts/config --enable STATIC
make oldconfig
make -j$(nproc)
make CONFIG_PREFIX="../../librespace" install
cd ../..
cat << EOF > librespace/etc/librespace_version
0.1
EOF

