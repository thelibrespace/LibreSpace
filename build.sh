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

cat << EOF > librespace/etc/os-release
NAME="LibreSpace"
PRETTY_NAME="LibreSpace 0.1"
ID=librespace
ID_LIKE=linux
VERSION="0.1"
VERSION_ID="0.1"
BUILD_ID=rolling
HOME_URL="https://github.com/thelibrespace/LibreSpace"
BUG_REPORT_URL="https://github.com/thelibrespace/LibreSpace/issues"
EOF

