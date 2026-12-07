# Báo cáo Triage Crash AFL++ — libsndfile v1.0.28

## 1. Tổng quan chiến dịch Fuzzing & Kết quả Triage

* **Mục tiêu:** `target/libsndfile-1.0.28/programs/sndfile-convert` (biên dịch bằng `afl-clang-fast` kèm AddressSanitizer).
* **Quy mô chiến dịch:** 4 tiến trình chạy song song (`main`, `s1`, `s2`, `s3`) trong **18 giờ thực tế** (tương đương **72 CPU-giờ / 3 CPU-ngày**), đạt **105 triệu** lần thực thi (tốc độ cộng dồn **1.613 execs/sec**), độ ổn định **99.95%**, độ phủ nhánh **15.69%**, ghi nhận **56 crash** (`main`: 16, `s1`: 15, `s2`: 11, `s3`: 14) và **0 hang**.
* **Phạm vi triage:** Toàn bộ 56 tệp crash trong `findings/afl_crashes/` (không tính tệp giữ chỗ).
* **Khả năng tái hiện:** 56/56 mẫu đều thuộc định dạng FLAC (magic `fLaC`) và tái hiện 100% với binary ASan.
* **Chữ ký ngăn xếp chung:** `flac_buffer_copy -> flac_read_loop -> flac_read_flac2i -> sf_readf_int`.
* **Số lỗ hổng gốc duy nhất (Unique Bug):** **1 (`U1`)**. 56 tệp `sig-06` là các biến thể đột biến đầu vào khác nhau cùng kích hoạt một điểm lỗi tại `src/flac.c:267`, không phải 56 lỗ hổng độc lập.
* **Phân bố biểu hiện ASan:** **52 mẫu** `heap-buffer-overflow` (READ) và **4 mẫu** `SEGV` đọc địa chỉ không hợp lệ (`0x4`).

---

## 2. Phân tích lỗ hổng gốc duy nhất — U1

* **Tên lỗi:** Đọc vượt biên bộ nhớ Heap do thay đổi số kênh (channel count) giữa luồng FLAC.
* **Phân loại & Mức độ:** **High** — **CWE-125** (*Out-of-bounds Read*). Tác động đã xác nhận là làm sập tiến trình (Crash/DoS); chưa có bằng chứng cho phép thực thi mã tùy ý trong tập mẫu này.
* **Vị trí mã nguồn:** `target/libsndfile-1.0.28/src/flac.c` (hàm `flac_buffer_copy`, dòng 166–271; điểm gây lỗi trực tiếp tại **dòng 267**).

### Nguyên nhân gốc rễ (Root Cause)
Tại dòng 267, vòng lặp sao chép mẫu âm thanh thực hiện truy cập `buffer[j][pflac->bufferpos]`. Các điều kiện kiểm tra hiện tại chỉ ràng buộc vùng đích (`offset + channels > pflac->len`) và `blocksize`, nhưng hoàn toàn tin tưởng `frame->header.channels`, `frame->header.blocksize` cùng mảng con trỏ kênh do decoder `libFLAC` cung cấp.

Khi luồng FLAC bị đột biến làm thay đổi số kênh giữa các frame (ví dụ đang giải mã luồng 2 kênh đột ngột chuyển sang 1 kênh), `flac_buffer_copy()` vẫn tiếp tục sao chép theo cấu trúc kênh cũ. Kết quả là `buffer[j]` trỏ sang vùng nhớ có kích thước không khớp hoặc con trỏ `NULL`/không hợp lệ, dẫn đến đọc vượt biên vùng heap hoặc lỗi truy cập vùng nhớ `0x4`.

### Bằng chứng từ AddressSanitizer
* **52 mẫu (`heap-buffer-overflow`):** `READ of size 4` tại `src/flac.c:267:41`; vùng nhớ bị đọc tràn thuộc vùng heap do `libFLAC` cấp phát.
* **4 mẫu (`SEGV`):** `SEGV on unknown address 0x4` (`READ`) tại đúng vị trí `src/flac.c:267:41`.
* **Kết luận gom nhóm:** Cả 56 mẫu chia sẻ chung frame đầu tiên (`#0`) và cùng số dòng/cột `flac.c:267:41`; sự khác biệt giữa 52 và 4 mẫu chỉ nằm ở biểu hiện lỗi bộ nhớ tùy theo cách đột biến dữ liệu.

---

## 3. Đối chiếu CVE & Bản vá Upstream

| Mã CVE | Đánh giá | Cơ sở đối chiếu |
| :--- | :--- | :--- |
| **CVE-2017-8363** | **Khớp chính xác (ID đại diện cho U1)** | Mô tả lỗi *heap-based buffer over-read* trong `flac_buffer_copy()` của `libsndfile` 1.0.28; stack trace của 52 mẫu ASan trùng khớp tuyệt đối với vị trí `flac.c:267:41`. |
| **CVE-2017-8362** | **Biểu hiện liên quan (không tách bug mới)** | Mô tả *invalid read* trong cùng hàm `flac_buffer_copy()`; phù hợp với 4 mẫu `SEGV read 0x4` nhưng xuất phát từ cùng nguyên nhân gốc `U1`. |
| **CVE-2017-8361** | Không khớp | Là lỗi *global-buffer-overflow*, trong khi toàn bộ 56 mẫu chỉ ghi nhận *heap over-read* hoặc *invalid/NULL read*. |
| **CVE-2017-7741 / CVE-2017-7742** | Không khớp | Thuộc nhóm lỗi cũ ở luồng resample/phiên bản trước 1.0.28, không nằm trên đường thực thi của chiến dịch này. |

**Thông tin bản vá upstream:**
* **Commit vá lỗi:** `fd0484aba8e51d16af1e3a880f9b8b857b385eb3` (*"FLAC: Fix a buffer read overrun"*).
* **Cơ chế khắc phục:** Phát hiện sự thay đổi `channel count` giữa luồng FLAC và dừng giải mã sớm kèm mã lỗi trước khi truyền bộ đệm vào `flac_buffer_copy()`.
* **Nguồn tham chiếu:**
  * NVD CVE-2017-8363: `https://nvd.nist.gov/vuln/detail/CVE-2017-8363`
  * NVD CVE-2017-8362: `https://nvd.nist.gov/vuln/detail/CVE-2017-8362`
  * Upstream Issue #233: `https://github.com/libsndfile/libsndfile/issues/233`
  * Upstream Commit: `https://github.com/libsndfile/libsndfile/commit/fd0484aba8e51d16af1e3a880f9b8b857b385eb3`

---

## 4. Phương pháp, Môi trường & Hạn chế

* **Binary kiểm chứng:** `target/libsndfile-1.0.28/programs/sndfile-convert` (Build ID: `b9b65f329de9026796e6e19ba8fd0977d4429798`, tích hợp AFL++ và ASan).
* **Ghi chú môi trường tái hiện:** Trên máy thực hiện triage không có sẵn thư viện `libFLAC.so.14`, nên đã nạp bản runtime `libFLAC` tương thích ABI đặt tạm trong `/tmp` để chạy lại mà không chỉnh sửa mã nguồn hay binary trong repo. *(Khuyến nghị chạy xác nhận lại 1 mẫu đại diện trên đúng máy build gốc để đồng bộ môi trường.)*
* **Giới hạn bề mặt tấn công (Reachability):** Lệnh fuzzing `sndfile-convert @@ /dev/shm/afl_out_*.wav` sử dụng định dạng đầu ra mặc định (PCM WAV), do đó fuzzer không đi vào các nhánh mã hóa chuyên biệt như `-alaw` hay `-ulaw` (`d2alaw_array`, `d2ulaw_array`). Đây là nguyên nhân chính khiến độ phủ dừng ở `15.69%` và các lỗi thuộc nhánh mã hóa được phát hiện bởi ESBMC thay vì AFL++.
* **Dữ liệu chi tiết:** Bảng phân loại đầy đủ 56 mẫu đầu vào được lưu tại `findings/afl_crash_triage.tsv`.

---

## 5. Tóm tắt đưa vào báo cáo nhóm

> Sau 18 giờ fuzzing song song trên 4 nhân (72 CPU-giờ, 105 triệu lần thực thi), AFL++ thu được 56 tệp crash nhưng quá trình triage bằng ASan xác định tất cả đều hội tụ về **1 lỗ hổng gốc duy nhất (`U1`)**: khi tệp FLAC thay đổi số kênh giữa luồng, hàm `flac_buffer_copy()` tại `src/flac.c:267` thực hiện đọc vượt biên bộ nhớ heap. Trong 56 mẫu, 52 mẫu biểu hiện dưới dạng `heap-buffer-overflow` (khớp chính xác **CVE-2017-8363**) và 4 mẫu biểu hiện dưới dạng `SEGV` đọc địa chỉ `0x4` (tương ứng biểu hiện **CVE-2017-8362** trên cùng một nguyên nhân gốc).