# LibreSpace

[![Project LibreSpace](https://img.shields.io/badge/Project-LibreSpace-2ea44f?style=for-the-badge)](https://github.com/thelibrespace/librespace)
[![License: GPL-2.0](https://img.shields.io/badge/License-GPL--2.0-blue?style=for-the-badge)](https://www.gnu.org/licenses/old-licenses/gpl-2.0.html)

LibreSpace is an userspace project that builds BusyBox and librespace-utils on your computer and generates an full chroot.
How-to-use building scripts?
```bash
./build.sh
```
Builds the project.
```bash
./add-package.sh (PACKAGE)
```
Adds a .tar.zst (in case, a LibreSpace package) to your building chroot (needs to be already built)

Studying a LibreSpace package.
Imagine the structure of a package like this.
```txt
Package
|_ usr
   |_ bin
      |_ busybox
   |_ lib
      |_ example.a
```
No information file. Just your modify on the root filesystem.


