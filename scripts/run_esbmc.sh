#!/bin/bash
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$PROJECT_ROOT/target/libsndfile-1.0.28/src"
OUT_DIR="$PROJECT_ROOT/findings/esbmc_reports"
SUMMARY_FILE="$OUT_DIR/summary_table.md"

mkdir -p "$OUT_DIR"

# Danh sách cặp: <tên_file>:<hàm_entry_point>
TARGETS=(
    "wav.c:wav_open"
    "aiff.c:aiff_open"
    "flac.c:flac_open"
    "au.c:au_open"
)

echo "| File mục tiêu | Hàm kiểm tra | Tổng thuộc tính | Số lỗi phát hiện (Failed) | Kết luận |" > "$SUMMARY_FILE"
echo "|---|---|---|---|---|" >> "$SUMMARY_FILE"

for item in "${TARGETS[@]}"; do
    FILE="${item%%:*}"
    FUNC="${item##*:}"
    REPORT="$OUT_DIR/${FILE%.c}_report.txt"
    
    echo "[*] Đang quét $FILE (hàm $FUNC)..."
    esbmc "$SRC_DIR/$FILE" -I "$SRC_DIR" \
        -D_BITS_TYPES_STRUCT_IOVEC_H=1 \
        -D__iovec_defined=1 \
        -DHAVE_EXTERNAL_XIPH_LIBS=1 \
        --function "$FUNC" \
        --overflow-check --memory-leak-check --no-align-check \
        --multi-property --unwind 2 --no-unwinding-assertions \
        --timeout 60 > "$REPORT" 2>&1 || true

    # Rút trích dòng thống kê cuối file
    STATS=$(grep -E "properties failed" "$REPORT" || echo "Timeout / Error")
    VERDICT=$(grep -E "VERIFICATION (FAILED|SUCCESSFUL)" "$REPORT" || echo "UNKNOWN")
    
    echo "| \`$FILE\` | \`$FUNC\` | Xem log | $STATS | **$VERDICT** |" >> "$SUMMARY_FILE"
done

echo "[+] Hoàn tất! Xem bảng tổng hợp tại: $SUMMARY_FILE"