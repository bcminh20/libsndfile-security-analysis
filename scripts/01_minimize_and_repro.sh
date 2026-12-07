#!/bin/bash
set -euo pipefail

# ==============================================================================
# 01_minimize_and_repro.sh
# - Tự động chọn 2 mẫu crash nhỏ nhất (Heap OOB & SEGV 0x4) từ findings/afl_crashes/
# - Tối thiểu hóa PoC bằng afl-tmin -> findings/poc_minimized/
# - Tái hiện trên máy build gốc với symbolize=1 -> findings/asan_logs/
# - Lưu checksum SHA-256 và dọn sạch các file decoy.txt
#
# Cách dùng:
#   ./scripts/01_minimize_and_repro.sh
#   (Hoặc chỉ định tay): ./scripts/01_minimize_and_repro.sh <file_oob> <file_segv>
# ==============================================================================

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_BIN="$PROJECT_ROOT/target/libsndfile-1.0.28/programs/sndfile-convert"
CRASH_DIR="$PROJECT_ROOT/findings/afl_crashes"
POC_DIR="$PROJECT_ROOT/findings/poc_minimized"
ASAN_DIR="$PROJECT_ROOT/findings/asan_logs"

if [ ! -x "$TARGET_BIN" ]; then
    echo "[-] Không tìm thấy binary ASan tại: $TARGET_BIN"
    echo "    Hãy chạy ./scripts/build_asan.sh trước."
    exit 1
fi

if ! command -v afl-tmin >/dev/null 2>&1; then
    echo "[-] Không tìm thấy lệnh afl-tmin trong PATH."
    exit 1
fi

mkdir -p "$POC_DIR" "$ASAN_DIR"

CRASH_OOB="${1:-}"
CRASH_SEGV="${2:-}"

# Tự động tìm mẫu nhỏ nhất cho mỗi biểu hiện (heap-buffer-overflow & SEGV) nếu không truyền tham số
if [ -z "$CRASH_OOB" ] || [ -z "$CRASH_SEGV" ]; then
    echo "[*] Đang quét findings/afl_crashes/ theo kích thước tăng dần để chọn 2 mẫu đại diện nhỏ nhất..."
    export ASAN_OPTIONS="abort_on_error=1:symbolize=0:detect_leaks=0"

    while IFS= read -r line; do
        f="${line#* }"
        [ -f "$f" ] || continue
        [[ "$(basename "$f")" == *decoy* ]] && continue

        OUT="$("$TARGET_BIN" "$f" /dev/shm/scan_pick.wav 2>&1 || true)"

        if [ -z "$CRASH_OOB" ] && echo "$OUT" | grep -q "heap-buffer-overflow"; then
            CRASH_OOB="$f"
            echo "    [+] Chọn mẫu Heap OOB nhỏ nhất : $(basename "$f") ($(stat -c%s "$f") bytes)"
        fi
        if [ -z "$CRASH_SEGV" ] && echo "$OUT" | grep -q "SEGV on unknown address"; then
            CRASH_SEGV="$f"
            echo "    [+] Chọn mẫu SEGV 0x4 nhỏ nhất : $(basename "$f") ($(stat -c%s "$f") bytes)"
        fi

        if [ -n "$CRASH_OOB" ] && [ -n "$CRASH_SEGV" ]; then
            break
        fi
    done < <(find "$CRASH_DIR" -maxdepth 1 -type f ! -name "*decoy*" -printf "%s %p\n" | sort -n)
    rm -f /dev/shm/scan_pick.wav
fi

if [ -z "$CRASH_OOB" ] && [ -z "$CRASH_SEGV" ]; then
    echo "[-] Không tìm thấy mẫu crash ASan nào trong $CRASH_DIR"
    exit 1
fi

export AFL_SKIP_CPUFREQ=1
export AFL_I_DONT_CARE_ABOUT_MISSING_CRASHES=1

# Hàm hỗ trợ tối thiểu hóa + ghi log ASan sạch
minimize_and_log() {
    local src_file="$1"
    local out_poc="$2"
    local out_log="$3"
    local label="$4"

    echo ""
    echo "[*] Đang tối thiểu hóa ($label) bằng afl-tmin..."
    ASAN_OPTIONS="abort_on_error=1:symbolize=0:detect_leaks=0" \
        afl-tmin -i "$src_file" -o "$out_poc" -m none -- \
        "$TARGET_BIN" @@ /dev/shm/tmin_out.wav

    rm -f /dev/shm/tmin_out.wav

    local orig_sz min_sz
    orig_sz=$(stat -c%s "$src_file")
    min_sz=$(stat -c%s "$out_poc")
    echo "[+] Kích thước ($label): ${orig_sz} bytes -> ${min_sz} bytes"

    echo "[*] Đang tái hiện PoC tối thiểu hóa trên máy build gốc để ghi log ASan..."
    ASAN_OPTIONS="abort_on_error=1:symbolize=1:detect_leaks=0" \
        "$TARGET_BIN" "$out_poc" /dev/shm/repro_out.wav > "$out_log" 2>&1 || true
    rm -f /dev/shm/repro_out.wav

    if grep -q "flac.c:267" "$out_log"; then
        echo "[+] Xác nhận log ASan khớp src/flac.c:267 -> $out_log"
    else
        echo "[!] Cảnh báo: Không thấy 'flac.c:267' trong $out_log (hãy kiểm tra lại file log)."
    fi
}

[ -n "$CRASH_OOB" ] && minimize_and_log \
    "$CRASH_OOB" \
    "$POC_DIR/poc_u1_heap_oob.flac" \
    "$ASAN_DIR/u1_heap_oob_cve_2017_8363.log" \
    "Heap-buffer-overflow / CVE-2017-8363"

[ -n "$CRASH_SEGV" ] && minimize_and_log \
    "$CRASH_SEGV" \
    "$POC_DIR/poc_u1_segv_0x4.flac" \
    "$ASAN_DIR/u1_segv_0x4_cve_2017_8362.log" \
    "SEGV read 0x4 / CVE-2017-8362"

echo ""
echo "[*] Đang lưu SHA-256 checksum bằng chứng tái hiện..."
sha256sum "$TARGET_BIN" "$POC_DIR"/*.flac > "$ASAN_DIR/repro_checksums.txt"

echo "[*] Đang dọn sạch các file decoy.txt..."
rm -f "$PROJECT_ROOT/findings/afl_crashes/decoy.txt" \
      "$PROJECT_ROOT/findings/asan_logs/decoy.txt" \
      "$PROJECT_ROOT/docs/final_presentation/another_decoy.txt"

echo ""
echo "=========================================================="
echo "[+] HOÀN TẤT BƯỚC 1: TỐI THIỂU HÓA PoC & CỐ ĐỊNH BẰNG CHỨNG"
echo "    - PoC tối thiểu hóa : $POC_DIR"
echo "    - Log ASan đầy đủ   : $ASAN_DIR"
echo "=========================================================="
grep -n "SUMMARY:\|flac.c:267" "$ASAN_DIR"/*.log || true
