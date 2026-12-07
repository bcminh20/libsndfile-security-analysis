#!/bin/bash
set -euo pipefail

# ==============================================================================
# 02_apply_patches.sh (v2)
# - Sao lưu mã nguồn gốc (*.orig) nếu chưa có
# - Áp dụng bản vá bảo mật cho libsndfile v1.0.28:
#     1. src/flac.c     :
#          (a) CVE-2017-8363 / CVE-2017-8362: Chặn thay đổi số kênh giữa luồng
#              trong flac_buffer_copy() và trả về WRITE_STATUS_ABORT khi có lỗi.
#          (b) Lỗi stale pflac->frame trong flac_read_loop(): Xóa pflac->frame = NULL
#              trước khi gọi FLAC__stream_decoder_process_single() để tránh tái sử dụng
#              con trỏ wbuffer cũ với frame->header.blocksize mới bị ghi đè khi frame lỗi.
#     2. src/alaw.c     : CVE-2017-14245 (isfinite + bounds clamping alaw_encode)
#     3. src/ulaw.c     : CVE-2017-14246 (isfinite + bounds clamping ulaw_encode)
#     4. src/double64.c : CVE-2017-14634 (SF_MAX_CHANNELS + blockwidth > 0 check)
# - Xuất 4 file unified diff (.patch) vào thư mục patches/
#
# Cách dùng:
#   ./scripts/02_apply_patches.sh           # Áp dụng bản vá và xuất .patch
#   ./scripts/02_apply_patches.sh --revert  # Khôi phục mã nguồn gốc từ *.orig
# ==============================================================================

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TARGET_DIR="$PROJECT_ROOT/target/libsndfile-1.0.28"
SRC_DIR="$TARGET_DIR/src"
PATCH_DIR="$PROJECT_ROOT/patches"
FILES=("flac.c" "alaw.c" "ulaw.c" "double64.c")

if [ ! -d "$SRC_DIR" ]; then
    echo "[-] Không tìm thấy thư mục mã nguồn tại: $SRC_DIR"
    exit 1
fi

# Chế độ khôi phục mã nguồn gốc
if [ "${1:-}" = "--revert" ]; then
    echo "[*] Đang khôi phục mã nguồn gốc từ các file *.orig..."
    for f in "${FILES[@]}"; do
        if [ -f "$SRC_DIR/${f}.orig" ]; then
            cp "$SRC_DIR/${f}.orig" "$SRC_DIR/$f"
            echo "    [+] Đã khôi phục src/$f"
        else
            echo "    [!] Không tìm thấy $SRC_DIR/${f}.orig (bỏ qua)"
        fi
    done
    echo "[+] Hoàn tất khôi phục mã nguồn gốc."
    exit 0
fi

mkdir -p "$PATCH_DIR"

echo "[*] Kiểm tra bản sao lưu mã nguồn gốc (*.orig)..."
for f in "${FILES[@]}"; do
    if [ ! -f "$SRC_DIR/${f}.orig" ]; then
        cp "$SRC_DIR/$f" "$SRC_DIR/${f}.orig"
        echo "    [+] Đã sao lưu src/${f}.orig"
    else
        cp "$SRC_DIR/${f}.orig" "$SRC_DIR/$f"
        echo "    [*] Đã khôi phục từ src/${f}.orig trước khi áp dụng lại bản vá"
    fi
done

echo "[*] Đang áp dụng 4 bản vá mã nguồn..."
python3 - "$SRC_DIR" << 'PYEOF'
import os
import re
import sys

src_dir = sys.argv[1]

# --- 1. Patch src/flac.c (U1a: channel-count change + U1b: stale pflac->frame in flac_read_loop) ---
common_h = open(os.path.join(src_dir, "common.h"), encoding="utf-8", errors="ignore").read()
flac_err_code = "SFE_FLAC_BAD_HEADER" if "SFE_FLAC_BAD_HEADER" in common_h else "SFE_FLAC_LOST_SYNC"

flac_path = os.path.join(src_dir, "flac.c")
flac_src = open(flac_path, encoding="utf-8", errors="ignore").read()

# 1a. Kiểm tra thay đổi số kênh trong flac_buffer_copy()
m_func = re.search(r"flac_buffer_copy\s*\(\s*SF_PRIVATE\s*\*\s*psf\s*\)\s*\{", flac_src)
if not m_func:
    raise RuntimeError("Không tìm thấy hàm flac_buffer_copy trong src/flac.c")

guard_code = (
    "\tif (frame->header.channels != (unsigned) psf->sf.channels)\n"
    "\t{\tpsf_log_printf (psf, \"Error: FLAC frame changed from %d to %u channels\\n\"\n"
    "\t\t\t\t\t\"Nothing to do but to error out.\\n\",\n"
    "\t\t\t\t\tpsf->sf.channels, frame->header.channels) ;\n"
    f"\t\tpsf->error = {flac_err_code} ;\n"
    "\t\treturn 0 ;\n"
    "\t\t} ;\n\n"
)

func_start = m_func.end()
m_anchor = re.search(
    r"(^[ \t]*if\s*\(\s*pflac->ptr\s*==\s*NULL\s*\)|^[ \t]*channels\s*=\s*frame->header\.channels)",
    flac_src[func_start:func_start + 1500],
    re.MULTILINE,
)
if not m_anchor:
    raise RuntimeError("Không xác định được vị trí chèn guard trong flac_buffer_copy")

insert_pos = func_start + m_anchor.start()
flac_patched = flac_src[:insert_pos] + guard_code + flac_src[insert_pos:]

# 1b. Trả về WRITE_STATUS_ABORT trong sf_flac_write_callback nếu flac_buffer_copy phát hiện lỗi
flac_patched, n_cb = re.subn(
    r"([ \t]*flac_buffer_copy\s*\(\s*psf\s*\)\s*;\s*\n)([ \t]*return\s+FLAC__STREAM_DECODER_WRITE_STATUS_CONTINUE\s*;)",
    r"\1\n\tif (psf->error != 0)\n\t{\tpflac->frame = NULL ;\n\t\treturn FLAC__STREAM_DECODER_WRITE_STATUS_ABORT ;\n\t\t} ;\n\n\2",
    flac_patched,
    count=1,
)
if n_cb != 1:
    raise RuntimeError("Không tìm thấy sf_flac_write_callback trong src/flac.c")

# 1c. Xóa pflac->frame = NULL trước khi giải mã frame mới trong flac_read_loop()
flac_patched, n_loop = re.subn(
    r"while\s*\(\s*pflac->pos\s*<\s*pflac->len\s*\)\s*\n([ \t]*)\{\s*if\s*\(\s*FLAC__stream_decoder_process_single\s*\(\s*pflac->fsd\s*\)\s*==\s*0\s*\)",
    r"while (psf->error == 0 && pflac->pos < pflac->len)\n\1{\tpflac->frame = NULL ;\n\1\tif (FLAC__stream_decoder_process_single (pflac->fsd) == 0)",
    flac_patched,
    count=1,
)
if n_loop != 1:
    raise RuntimeError("Không tìm thấy vòng lặp while trong flac_read_loop() của src/flac.c")

flac_patched, n_state = re.subn(
    r"if\s*\(\s*state\s*>=\s*FLAC__STREAM_DECODER_END_OF_STREAM\s*\)",
    "if (psf->error != 0 || state >= FLAC__STREAM_DECODER_END_OF_STREAM)",
    flac_patched,
    count=1,
)
if n_state != 1:
    raise RuntimeError("Không tìm thấy kiểm tra state trong flac_read_loop() của src/flac.c")

open(flac_path, "w", encoding="utf-8").write(flac_patched)
print(f"    [+] Đã vá src/flac.c (channel-count guard + stale pflac->frame fix, error={flac_err_code})")

# --- 2 & 3. Patch src/alaw.c (CVE-2017-14245) & src/ulaw.c (CVE-2017-14246) ---
def patch_compand_array(filename, func_name, array_name, cve_id):
    path = os.path.join(src_dir, filename)
    content = open(path, encoding="utf-8", errors="ignore").read()

    if "<math.h>" not in content:
        content = re.sub(r"(#include\s+<stdio\.h>)", r"\1\n#include\t<math.h>", content, count=1)

    pat = re.compile(
        rf"({func_name}\s*\([^)]*\)\s*\{{)(.*?)(\n\}}\s*/\*\s*{func_name}\s*\*/)",
        re.DOTALL,
    )
    m = pat.search(content)
    if not m:
        raise RuntimeError(f"Không tìm thấy hàm {func_name} trong src/{filename}")

    old_body = m.group(2)
    neg_mask = "0x7F & " if "0x7F &" in old_body else ("0x7f & " if "0x7f &" in old_body else "0x7F & ")

    new_body = (
        "\twhile (--count >= 0)\n"
        "\t{\tdouble val = ptr [count] ;\n"
        "\t\tlong idx ;\n"
        "\n"
        "\t\tif (! isfinite (val))\n"
        f"\t\t{{\tbuffer [count] = {array_name} [0] ;\n"
        "\t\t\tcontinue ;\n"
        "\t\t\t} ;\n"
        "\n"
        "\t\tif (val >= 0.0)\n"
        "\t\t{\tidx = lrint (normfact * val) ;\n"
        "\t\t\tif (idx < 0)\n"
        "\t\t\t\tidx = 0 ;\n"
        f"\t\t\telse if (idx >= (long) ARRAY_LEN ({array_name}))\n"
        f"\t\t\t\tidx = ARRAY_LEN ({array_name}) - 1 ;\n"
        f"\t\t\tbuffer [count] = {array_name} [idx] ;\n"
        "\t\t\t}\n"
        "\t\telse\n"
        "\t\t{\tidx = lrint (-normfact * val) ;\n"
        "\t\t\tif (idx < 0)\n"
        "\t\t\t\tidx = 0 ;\n"
        f"\t\t\telse if (idx >= (long) ARRAY_LEN ({array_name}))\n"
        f"\t\t\t\tidx = ARRAY_LEN ({array_name}) - 1 ;\n"
        f"\t\t\tbuffer [count] = {neg_mask}{array_name} [idx] ;\n"
        "\t\t\t} ;\n"
        "\t\t} ;"
    )

    patched = content[:m.start(2)] + new_body + content[m.end(2):]
    open(path, "w", encoding="utf-8").write(patched)
    print(f"    [+] Đã vá src/{filename} :: {func_name} ({cve_id})")

patch_compand_array("alaw.c", "d2alaw_array", "alaw_encode", "CVE-2017-14245")
patch_compand_array("ulaw.c", "d2ulaw_array", "ulaw_encode", "CVE-2017-14246")

# --- 4. Patch src/double64.c (CVE-2017-14634) ---
d64_path = os.path.join(src_dir, "double64.c")
d64_src = open(d64_path, encoding="utf-8", errors="ignore").read()

d64_new, n1 = re.subn(
    r"if\s*\(\s*psf->sf\.channels\s*<\s*1\s*\)",
    "if (psf->sf.channels < 1 || psf->sf.channels > SF_MAX_CHANNELS)",
    d64_src,
    count=1,
)
if n1 != 1:
    raise RuntimeError("Không tìm thấy 'if (psf->sf.channels < 1)' trong src/double64.c")

d64_new, n2 = re.subn(
    r"([ \t]*)(psf->sf\.frames\s*=\s*psf->datalength\s*/\s*psf->blockwidth\s*;)",
    r"\1if (psf->blockwidth <= 0)\n\1\treturn SFE_INTERNAL ;\n\1\2",
    d64_new,
    count=1,
)
if n2 != 1:
    raise RuntimeError("Không tìm thấy phép chia psf->blockwidth trong src/double64.c")

open(d64_path, "w", encoding="utf-8").write(d64_new)
print("    [+] Đã vá src/double64.c :: double64_init (CVE-2017-14634)")
PYEOF

echo ""
echo "[*] Đang xuất 4 file .patch vào thư mục patches/..."
cd "$TARGET_DIR"
diff -u src/flac.c.orig src/flac.c > "$PATCH_DIR/01_fix_cve_2017_8363_flac.patch" || true
diff -u src/alaw.c.orig src/alaw.c > "$PATCH_DIR/02_fix_cve_2017_14245_alaw.patch" || true
diff -u src/ulaw.c.orig src/ulaw.c > "$PATCH_DIR/03_fix_cve_2017_14246_ulaw.patch" || true
diff -u src/double64.c.orig src/double64.c > "$PATCH_DIR/04_fix_cve_2017_14634_double64.patch" || true

echo ""
echo "=========================================================="
echo "[+] HOÀN TẤT BƯỚC 2: VÁ LỖI (v2) & XUẤT PATCH"
ls -lh "$PATCH_DIR"/*.patch
echo "=========================================================="
echo "[*] Bước tiếp theo: Chạy ./scripts/03_verify_regression.sh để build lại và kiểm chứng."