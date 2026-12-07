# Báo cáo Tiến độ: Phân tích Bảo mật `libsndfile` v1.0.28

* **Đối tượng phân tích:** `libsndfile` v1.0.28 (`sndfile-convert` và các mô-đun lõi trong `src/`).
* **Phương pháp:** So sánh phân tích động (**AFL++ kết hợp AddressSanitizer**) và kiểm chứng mô hình giới hạn (**ESBMC**).
* **Ngày cập nhật:** 29/11/2026.

---

## 1. Tổng quan tiến độ

| Hạng mục | Trạng thái | Tóm tắt kết quả |
| :--- | :---: | :--- |
| **1. Dựng môi trường & Biên dịch ASan** | Hoàn thành | Biên dịch thành công `libsndfile` v1.0.28 bằng `afl-clang-fast` + ASan, bật đầy đủ hỗ trợ `FLAC/Ogg/Vorbis`, xây dựng tập `seeds/` gọn nhẹ đa định dạng. |
| **2. Fuzzing động (AFL++)** | Hoàn thành | Chạy song song 4 tiến trình (`main`, `s1`, `s2`, `s3`) trong **18 giờ thực tế** (**72 CPU-giờ**), đạt **105 triệu** lần thực thi, thu được **56 crash**. |
| **3. Triage Crash & Đối chiếu CVE** | Hoàn thành | Tái hiện 56/56 mẫu bằng ASan, khử trùng lặp về **1 lỗ hổng gốc duy nhất (`U1`)** tại `src/flac.c:267`, khớp **CVE-2017-8363** (và biểu hiện **CVE-2017-8362**). |
| **4. Kiểm chứng tĩnh (ESBMC)** | Đang hoàn thiện (~85%) | Đã quét 7 mô-đun (`wav`, `aiff`, `flac`, `au`, `alaw`, `ulaw`, `double64`), xác nhận **CVE-2017-14245** và **CVE-2017-14246**, ghi nhận thêm 2 vị trí `division by zero` đang xác minh thủ công. |
| **5. So sánh & Báo cáo cuối kỳ** | Đang thực hiện | Đã hoàn tất phân tích đối chứng giữa hai công cụ; đang tổng hợp slide thuyết trình. |

---

## 2. Kết quả thực nghiệm chính

### 2.1. Phân tích động (AFL++ + ASan)
* **Thông số chiến dịch:** 4 nhân chạy song song trong 18 giờ (72 CPU-giờ), tổng cộng **105 triệu** lần thực thi, tốc độ cộng dồn **1.613 execs/sec**, độ ổn định **99.95%**, độ phủ nhánh **15.69%**, **56 crash** và **0 hang**.
* **Kết quả Triage (`findings/afl_crash_triage.md`):**
  * Toàn bộ 56/56 mẫu đều là tệp FLAC (`fLaC`), chia sẻ chung stack trace `flac_buffer_copy -> flac_read_loop -> flac_read_flac2i -> sf_readf_int`.
  * Quy về **1 lỗi gốc duy nhất (`U1`)** tại `src/flac.c:267` (**CWE-125**, mức độ **High**): khi luồng FLAC thay đổi số kênh giữa các frame, `flac_buffer_copy()` vẫn sao chép theo cấu trúc kênh cũ dẫn đến đọc vượt biên bộ nhớ heap.
  * **Phân bố biểu hiện:** 52 mẫu `heap-buffer-overflow` (khớp chính xác **CVE-2017-8363**) và 4 mẫu `SEGV` đọc địa chỉ `0x4` (tương ứng biểu hiện **CVE-2017-8362** trên cùng một nguyên nhân gốc).
  * **Bản vá upstream đối chiếu:** Commit `fd0484aba8e51d16af1e3a880f9b8b857b385eb3`.

### 2.2. Kiểm chứng tĩnh (ESBMC)
* **Phạm vi:** Quét 7 mô-đun lõi (`wav.c`, `aiff.c`, `flac.c`, `au.c`, `alaw.c`, `ulaw.c`, `double64.c`) với cấu hình `--overflow-check`, `--multi-property`, `--unwind 5`, `--timeout 180`, `--memlimit 4g`.
* **Lỗ hổng và ứng viên nổi bật:**
  * `src/alaw.c:350, 352` (`d2alaw_array`): Vi phạm biên mảng `alaw_encode` (**CWE-125**) $\rightarrow$ khớp **CVE-2017-14245**.
  * `src/ulaw.c:851, 853` (`d2ulaw_array`): Vi phạm biên mảng `ulaw_encode` (**CWE-125**) $\rightarrow$ khớp **CVE-2017-14246**.
  * `src/double64.c:252` (`double64_init`): Cảnh báo `division by zero` (ứng viên đối chiếu **CVE-2017-14634**, đang xác minh mã nguồn).
  * `src/wav.c:656, 658` (`wav_read_header`): Cảnh báo `division by zero` (đang xác minh thủ công).
* **Ghi nhận về báo động giả:** Khi chạy trực tiếp `--function` không có harness cấp phát sẵn `SF_PRIVATE *psf`, phần lớn cảnh báo thô (~90%) là lỗi `dereference failure: invalid pointer` / `NULL pointer`, cần lọc trước khi đưa vào thống kê cuối.

---

## 3. Nhận xét đối chứng giữa AFL++ và ESBMC

| Tiêu chí | AFL++ + ASan (Động) | ESBMC (Tĩnh / BMC) |
| :--- | :--- | :--- |
| **CVE / Lỗi tiêu biểu** | **CVE-2017-8363** (và biểu hiện **CVE-2017-8362**) tại `flac.c:267` | **CVE-2017-14245** (`alaw.c:350`), **CVE-2017-14246** (`ulaw.c:851`), ứng viên `double64.c:252` |
| **Ưu điểm nổi bật** | Không báo động giả, có ngay PoC tái hiện thực tế, đi sâu qua cả thư viện ngoài (`libFLAC`). | Tìm lỗi biên cực nhanh (mili-giây), kiểm tra được trực tiếp các hàm sâu không cần kích hoạt từ CLI. |
| **Hạn chế ghi nhận** | Phụ thuộc cờ dòng lệnh: lệnh `sndfile-convert` mặc định không đi vào nhánh mã hóa `-alaw`/`-ulaw` (độ phủ dừng ở 15.69%). | Tỷ lệ báo động giả cao nếu thiếu harness; bỏ sót callback `flac_buffer_copy` khi chỉ đặt entry point ở `flac_open`. |

> **Kết luận sơ bộ:** Hai phương pháp không giao nhau trong thử nghiệm hiện tại nhưng **bổ trợ trực tiếp cho nhau** — AFL++ phát hiện lỗi tích hợp sâu trong luồng giải mã `libFLAC`, còn ESBMC chỉ ra nhanh các lỗi thiếu kiểm tra biên ở các nhánh mã hóa chưa được chiến dịch fuzzing chạm tới.

---

## 4. Kế hoạch hoàn thiện

1. Cập nhật script `scripts/parse_esbmc_reports.py` để lọc bỏ báo động giả `dereference failure: invalid pointer` và xuất lại bảng thống kê gọn sạch cho ESBMC.
2. Kiểm tra thủ công mã nguồn tại `src/double64.c:252` và `src/wav.c:656, 658` để chốt kết luận cho 2 cảnh báo `division by zero`.
3. Lưu tối thiểu 2 log ASan đại diện (1 mẫu `heap-buffer-overflow` và 1 mẫu `SEGV`) vào `findings/asan_logs/`, xóa các tệp giữ chỗ (`decoy.txt`) còn sót.
4. Hoàn thiện báo cáo tổng kết và slide trình bày trong `docs/final_presentation/`.