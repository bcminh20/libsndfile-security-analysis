#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_BIN="$PROJECT_ROOT/target/libsndfile-1.0.28/programs/sndfile-convert"
SEEDS_DIR="$PROJECT_ROOT/seeds"
OUT_DIR="$PROJECT_ROOT/afl_out"

# Bỏ qua kiểm tra xung nhịp CPU và core_pattern trên WSL2
export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1
export AFL_SKIP_CPUFREQ=1

# Bắt buộc ASan phát tín hiệu SIGABRT khi thấy lỗi bộ nhớ và tắt symbolize để tối đa tốc độ
export ASAN_OPTIONS="abort_on_error=1:symbolize=0:detect_leaks=0"

# Khởi chạy AFL++ với -m none (không giới hạn bộ nhớ ảo của ASan)
afl-fuzz -i "$SEEDS_DIR" -o "$OUT_DIR" -m none -- "$TARGET_BIN" @@ /dev/shm/afl_out.wav