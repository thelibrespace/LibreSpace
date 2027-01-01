#!/usr/bin/env bash
# Builds BusyBox and utils.
mkdir -p librespace
mkdir -p librespace/bin
mkdir -p librespace/etc

cd external/busybox
make defconfig
sed -i '/^CONFIG_TC=/d; /^# CONFIG_TC is not set/d' .config
sed -i 's/^# CONFIG_STATIC is not set/CONFIG_STATIC=y/' .config
sed -i 's/^# CONFIG_ADDUSER is not set/CONFIG_ADDUSER=y/' .config
make oldconfig
cat .config > ../../librespace/etc/busybox_config.conf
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


