#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_BIN="$PROJECT_ROOT/target/libsndfile-1.0.28/programs/sndfile-convert"
SEEDS_DIR="$PROJECT_ROOT/seeds"
OUT_DIR="$PROJECT_ROOT/afl_out"

export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1
export AFL_SKIP_CPUFREQ=1
export ASAN_OPTIONS="abort_on_error=1:symbolize=0:detect_leaks=0"

PIDS=()
cleanup() {
    echo -e "\n[*] Đang dừng toàn bộ các tiến trình AFL++..."
    for pid in "${PIDS[@]}"; do
        kill "$pid" 2>/dev/null || true
    done
    rm -f /dev/shm/afl_out_*.wav
}
trap cleanup EXIT INT TERM

echo "[*] Khởi chạy 3 nhân Secondary (s1, s2, s3) chạy ngầm..."
afl-fuzz -i "$SEEDS_DIR" -o "$OUT_DIR" -S s1 -m none -- "$TARGET_BIN" @@ /dev/shm/afl_out_s1.wav > /dev/null 2>&1 &
PIDS+=($!)

afl-fuzz -i "$SEEDS_DIR" -o "$OUT_DIR" -S s2 -m none -- "$TARGET_BIN" @@ /dev/shm/afl_out_s2.wav > /dev/null 2>&1 &
PIDS+=($!)

afl-fuzz -i "$SEEDS_DIR" -o "$OUT_DIR" -S s3 -m none -- "$TARGET_BIN" @@ /dev/shm/afl_out_s3.wav > /dev/null 2>&1 &
PIDS+=($!)

sleep 2
echo "[*] Khởi chạy nhân Main..."
afl-fuzz -i "$SEEDS_DIR" -o "$OUT_DIR" -M main -m none -- "$TARGET_BIN" @@ /dev/shm/afl_out_main.wav