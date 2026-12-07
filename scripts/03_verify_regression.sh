#!/bin/bash
set -euo pipefail

# ==============================================================================
# 03_verify_regression.sh (v2)
# - Biên dịch lại binary ASan sau khi vá (gọi scripts/build_asan.sh)
# - Kiểm chứng hồi quy ĐỘNG: chạy lại toàn bộ 56 crash + PoC tối thiểu hóa -> kỳ vọng 0 crash
# - Kiểm chứng hồi quy TĨNH (ESBMC): đếm chính xác dòng FAILED trong bảng Results
# ==============================================================================

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="$PROJECT_ROOT/target/libsndfile-1.0.28"
SRC_DIR="$TARGET_DIR/src"
TARGET_BIN="$TARGET_DIR/programs/sndfile-convert"
REG_DYN_LOG="$PROJECT_ROOT/findings/regression_dynamic_report.txt"
ESBMC_AFTER_DIR="$PROJECT_ROOT/findings/esbmc_reports_after_patch"
HARNESS_FILE="$PROJECT_ROOT/scripts/esbmc_double64_harness.c"

mkdir -p "$ESBMC_AFTER_DIR"

echo "=========================================================="
echo "[1/3] Đang biên dịch lại libsndfile (ASan) sau khi vá lỗi..."
echo "=========================================================="
bash "$PROJECT_ROOT/scripts/build_asan.sh"

echo ""
echo "=========================================================="
echo "[2/3] Kiểm chứng hồi quy ĐỘNG trên toàn bộ tập crash & PoC..."
echo "=========================================================="
export ASAN_OPTIONS="abort_on_error=1:symbolize=1:detect_leaks=0"
: > "$REG_DYN_LOG"

TOTAL=0
CRASHED=0
SAFE=0

shopt -s nullglob
TEST_FILES=("$PROJECT_ROOT"/findings/afl_crashes/* "$PROJECT_ROOT"/findings/poc_minimized/*.flac)
shopt -u nullglob

for f in "${TEST_FILES[@]}"; do
    [ -f "$f" ] || continue
    [[ "$(basename "$f")" == *decoy* ]] && continue

    TOTAL=$((TOTAL + 1))
    set +e
    ERR_TMP="$("$TARGET_BIN" "$f" /dev/shm/reg_out.wav 2>&1)"
    RC=$?
    set -e

    if [ "$RC" -ge 128 ] || echo "$ERR_TMP" | grep -q "AddressSanitizer"; then
        CRASHED=$((CRASHED + 1))
        echo "[FAIL] $f (exit=$RC)" >> "$REG_DYN_LOG"
    else
        SAFE=$((SAFE + 1))
        echo "[PASS] $f (exit=$RC — thoát an toàn)" >> "$REG_DYN_LOG"
    fi
done
rm -f /dev/shm/reg_out.wav

{
    echo ""
    echo "=== TỔNG KẾT KIỂM CHỨNG HỒI QUY ĐỘNG ==="
    echo "Tổng mẫu kiểm tra : $TOTAL"
    echo "Thoát an toàn     : $SAFE"
    echo "Còn crash / ASan  : $CRASHED"
} | tee -a "$REG_DYN_LOG"

echo ""
echo "=========================================================="
echo "[3/3] Kiểm chứng hồi quy TĨNH bằng ESBMC..."
echo "=========================================================="

if ! command -v esbmc >/dev/null 2>&1; then
    echo "[!] Không tìm thấy esbmc trong PATH — bỏ qua phần kiểm chứng tĩnh."
    exit 0
fi

for item in "alaw.c:d2alaw_array" "ulaw.c:d2ulaw_array"; do
    FILE="${item%%:*}"
    FUNC="${item##*:}"
    OUT_TXT="$ESBMC_AFTER_DIR/${FILE%.c}_${FUNC}_patched.txt"
    echo "[*] Đang quét lại $FILE :: $FUNC..."

    esbmc "$SRC_DIR/$FILE" -I "$SRC_DIR" \
        -D_BITS_TYPES_STRUCT_IOVEC_H=1 \
        -D__iovec_defined=1 \
        --function "$FUNC" \
        --overflow-check \
        --no-align-check \
        --multi-property \
        --unwind 5 \
        --no-unwinding-assertions \
        --timeout 180 \
        --memlimit 4g \
        > "$OUT_TXT" 2>&1 || true

    BOUNDS_FAIL=$(grep -cE "^[[:space:]]*FAILED.*array bounds violated" "$OUT_TXT" || true)
    BOUNDS_PASS=$(grep -cE "^[[:space:]]*PASSED.*array bounds violated" "$OUT_TXT" || true)
    echo "    -> $FILE :: $FUNC | array bounds: ${BOUNDS_PASS} PASSED, ${BOUNDS_FAIL} FAILED"
done

cat << 'CEOF' > "$HARNESS_FILE"
#include "double64.c"

int main(void) {
    SF_PRIVATE psf;
    double64_init(&psf);
    return 0;
}
CEOF

D64_OUT="$ESBMC_AFTER_DIR/double64_harness_patched.txt"
echo "[*] Đang quét lại double64_init qua Driver Harness ($HARNESS_FILE)..."
esbmc "$HARNESS_FILE" -I "$SRC_DIR" \
    -D_BITS_TYPES_STRUCT_IOVEC_H=1 \
    -D__iovec_defined=1 \
    --overflow-check \
    --no-align-check \
    --multi-property \
    --unwind 5 \
    --no-unwinding-assertions \
    --timeout 180 \
    --memlimit 4g \
    > "$D64_OUT" 2>&1 || true

DIV0_FAIL=$(grep -cE "^[[:space:]]*FAILED.*division by zero" "$D64_OUT" || true)
DIV0_PASS=$(grep -cE "^[[:space:]]*PASSED.*division by zero" "$D64_OUT" || true)
INVPTR_FAIL=$(grep -cE "^[[:space:]]*FAILED.*dereference failure" "$D64_OUT" || true)
echo "    -> double64_init (harness) | division by zero: ${DIV0_PASS} PASSED, ${DIV0_FAIL} FAILED | dereference FAILED: ${INVPTR_FAIL}"

echo ""
echo "=========================================================="
echo "[+] HOÀN TẤT BƯỚC 3: KIỂM CHỨNG HỒI QUY ĐỘNG & TĨNH"
echo "    - Báo cáo hồi quy động : $REG_DYN_LOG"
echo "    - Log ESBMC sau vá     : $ESBMC_AFTER_DIR/"
echo "=========================================================="