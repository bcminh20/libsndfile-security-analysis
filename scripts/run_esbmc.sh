#!/bin/bash
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SRC_DIR="$PROJECT_ROOT/target/libsndfile-1.0.28/src"
OUT_DIR="$PROJECT_ROOT/findings/esbmc_reports"
SUMMARY_FILE="$OUT_DIR/summary_table.md"

mkdir -p "$OUT_DIR"

# Mở rộng danh sách: giữ các hàm *_open và bổ sung hàm giải mã lõi dễ chứa CVE
TARGETS=(
    "wav.c:wav_open"
    "aiff.c:aiff_open"
    "flac.c:flac_open"
    "au.c:au_open"
    "alaw.c:d2alaw_array"
    "ulaw.c:d2ulaw_array"
    "double64.c:double64_init"
    "ima_adpcm.c:ima_reader_init"
)

# Cấu hình chung
TIMEOUT=180
MEMLIMIT="4g"
UNWIND=5

cat << 'EOF' > "$SUMMARY_FILE"
| File mục tiêu | Hàm kiểm tra | Thời gian (s) | Lỗi phát hiện | Kết luận |
|---|---|---|---|---|
EOF

for item in "${TARGETS[@]}"; do
    FILE="${item%%:*}"
    FUNC="${item##*:}"
    SAFE_NAME="${FILE%.c}_${FUNC}"
    REPORT="$OUT_DIR/${SAFE_NAME}_report.txt"

    echo "[*] Đang quét $FILE :: $FUNC (timeout=${TIMEOUT}s, unwind=${UNWIND})..."
    START_TS=$(date +%s)

    # Bỏ --memory-leak-check (gây false positive cho *_open)
    # Thêm --memlimit để bảo vệ RAM WSL2, --no-div-by-zero-check KHÔNG bật (mặc định có kiểm tra chia 0)
    esbmc "$SRC_DIR/$FILE" -I "$SRC_DIR" \
        -D_BITS_TYPES_STRUCT_IOVEC_H=1 \
        -D__iovec_defined=1 \
        -DHAVE_EXTERNAL_XIPH_LIBS=1 \
        --function "$FUNC" \
        --overflow-check \
        --no-align-check \
        --multi-property \
        --unwind "$UNWIND" \
        --no-unwinding-assertions \
        --timeout "$TIMEOUT" \
        --memlimit "$MEMLIMIT" \
        > "$REPORT" 2>&1 || true

    END_TS=$(date +%s)
    ELAPSED=$((END_TS - START_TS))

    # Lọc sạch kết quả trên 1 dòng duy nhất để không vỡ bảng Markdown
    if grep -q "Timed out" "$REPORT"; then
        VERDICT="TIMEOUT"
        STATS="Hết thời gian (${TIMEOUT}s)"
    elif grep -q "VERIFICATION FAILED" "$REPORT"; then
        VERDICT="FAILED"
        STATS=$(grep -E "Violated property:|properties failed" "$REPORT" | tail -n 1 | tr '\n' ' ' | sed 's/|/-/g')
    elif grep -q "VERIFICATION SUCCESSFUL" "$REPORT"; then
        VERDICT="SUCCESSFUL"
        STATS="0 lỗi"
    elif grep -q "VERIFICATION UNKNOWN" "$REPORT"; then
        VERDICT="UNKNOWN"
        STATS="Vượt giới hạn unwind/solver"
    else
        VERDICT="ERROR"
        STATS=$(grep -iE "error:|CONVERSION ERROR" "$REPORT" | head -n 1 | tr '\n' ' ' | sed 's/|/-/g')
    fi

    echo "| \`$FILE\` | \`$FUNC\` | ${ELAPSED}s | ${STATS:-Xem log} | **${VERDICT}** |" >> "$SUMMARY_FILE"
done

echo "[+] Hoàn tất! Xem bảng tổng hợp tại: $SUMMARY_FILE"