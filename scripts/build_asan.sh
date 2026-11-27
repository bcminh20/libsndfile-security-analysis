#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="$PROJECT_ROOT/target/libsndfile-1.0.28"

if [ ! -d "$TARGET_DIR" ]; then
    echo "[-] Không tìm thấy thư mục mã nguồn tại: $TARGET_DIR"
    exit 1
fi

cd "$TARGET_DIR"

echo "[*] Đang dọn dẹp bản build cũ (nếu có)..."
make distclean 2>/dev/null || make clean 2>/dev/null || true

# Chạy autogen.sh nếu chưa có file configure
if [ ! -f "./configure" ]; then
    echo "[*] Đang chạy autogen.sh..."
    ./autogen.sh
fi

echo "[*] Đang cấu hình biên dịch với AFL++ (afl-clang-fast) và AddressSanitizer..."
export CC=afl-clang-fast
export CXX=afl-clang-fast++
export AFL_USE_ASAN=1
export CFLAGS="-g -O1 -fno-omit-frame-pointer -Wno-error=implicit-function-declaration"
export CXXFLAGS="-g -O1 -fno-omit-frame-pointer"
unset LDFLAGS

# Biên dịch tĩnh (--disable-shared) để nhúng thẳng libsndfile vào sndfile-convert
./configure --disable-shared

echo "[*] Đang biên dịch mã nguồn..."
touch aclocal.m4 configure Makefile.in */Makefile.in
make -C src -j$(nproc)
make -C programs -j$(nproc)

echo "[+] Biên dịch thành công!"
echo "[+] File thực thi mục tiêu: $TARGET_DIR/programs/sndfile-convert"