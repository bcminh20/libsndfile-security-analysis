Sau quá trình lọc bỏ các cảnh báo giả về con trỏ (`CWE-416/CWE-824`) do phân tích cô lập không có ngữ cảnh khởi tạo từ `sf_open()`, nhóm đã xác định được **4 nhóm lỗ hổng an toàn số học và bộ nhớ thực sự** trong mã nguồn `libsndfile` v1.0.28:

#### Phát hiện 1: Lỗi Chia cho 0 (Division by Zero - CWE-369) trong trình đọc Header WAV

- **Vị trí:** File `src/wav.c`, hàm `wav_read_header`, tại **dòng 656** và **dòng 658**.
    
- **Điều kiện vi phạm (Counterexample):**
    
    - Dòng 656: `!overflow("/", psf->filelength - psf->dataoffset, (signed long int)psf->blockwidth)` và `(signed long int)psf->blockwidth != 0`.
        
    - Dòng 658: `(signed long int)psf->blockwidth != 0` khi tính `psf->datalength / psf->blockwidth`.
        
- **Phân tích nguyên nhân gốc rễ:** Khi phân tích một file WAV bị làm lệch (malformed) phần cấu trúc chunk khiến biến `psf->blockwidth` chưa được gán giá trị dương (hoặc bằng `0` do số kênh `channels = 0` / `bytewidth = 0`), hàm `wav_read_header` thực hiện phép chia trực tiếp cho `psf->blockwidth` để tính tổng số khung âm thanh (`frames`) mà không có câu lệnh `if (psf->blockwidth > 0)` bảo vệ.
    
- **Tác động bảo mật:** Gây sập tiến trình ngay lập tức với tín hiệu lỗi phần cứng `SIGFPE` (Floating-point exception), dẫn đến tấn công Từ chối dịch vụ (Denial of Service - DoS).
    
- **Đối chiếu chéo với `src/au.c`:** Tại `src/au.c` (dòng 450, hàm `au_read_header`), ESBMC xác nhận thuộc tính `[au_read_header.division-by-zero.1]` đạt trạng thái **PASSED**. Điều này chứng tỏ lập trình viên đã kiểm tra điều kiện khác 0 cho `blockwidth` trong định dạng AU nhưng lại bỏ sót kiểm tra tương tự trong định dạng WAV.
    

#### Phát hiện 2: Tràn số nguyên khi nhân (Integer Overflow on Multiplication - CWE-190) khi tính thông số kênh âm thanh

- **Vị trí:**
    
    - `src/wav.c` (hàm `wav_open`): **Dòng 191** (`psf->bytewidth * psf->sf.channels`) và **Dòng 208** (`psf->sf.samplerate * psf->sf.channels`).
        
    - `src/au.c` (hàm `au_open`): **Dòng 134** (`psf->bytewidth * psf->sf.channels`).
        
    - `src/aiff.c` (hàm `aiff_write_header`): **Dòng 1254** (`psf->bytewidth * 8`).
        
- **Phân tích nguyên nhân gốc rễ:** Các giá trị `samplerate`, `channels`, và `bytewidth` được trích xuất từ header của file đầu vào. Khi nhân trực tiếp hai số nguyên kiểu `int` có giá trị lớn mà không ép kiểu lên 64-bit hoặc kiểm tra ngưỡng `INT_MAX`, kết quả phép nhân sẽ bị tràn số (wrap-around) thành số âm hoặc một số dương rất nhỏ.
    
- **Tác động bảo mật:** Giá trị `blockwidth` bị tính sai do tràn số nguyên thường được dùng làm cơ số để cấp phát bộ nhớ đệm (Heap buffer) ở các bước giải mã tiếp theo, tạo tiền đề trực tiếp cho lỗ hổng Tràn bộ đệm Heap (Heap-based Buffer Overflow).
    

#### Phát hiện 3: Tràn số nguyên dưới/trên khi tính toán Offset của Chunk (Integer Underflow/Overflow - CWE-190/191)

- **Vị trí:**
    
    - `src/wav.c` (hàm `wav_read_header`): **Dòng 655, 656** (`psf->filelength - psf->dataoffset`).
        
    - `src/au.c` (hàm `au_read_header`): **Dòng 337** (`psf->filelength - psf->dataoffset`) và **Dòng 340** (`psf->dataoffset - psf_ftell()`).
        
    - `src/aiff.c` (hàm `aiff_rewrite_header` & `aiff_write_header`): **Dòng 1166, 1418** (`psf->filelength - 8`), **Dòng 1170, 1178, 1188** (`(psf->rchunks.chunks + k)->offset - 8`), **Dòng 1189, 1614** (`psf->datalength + 8`), **Dòng 1427** (`psf->header.indx - 8`).
        
- **Phân tích nguyên nhân gốc rễ:** Mã nguồn giả định rằng kích thước file (`filelength`) luôn lớn hơn vị trí bắt đầu vùng dữ liệu (`dataoffset`) hoặc luôn lớn hơn kích thước tiêu đề chuẩn (8 bytes). Nếu một file âm thanh độc hại khai báo `dataoffset` lớn hơn kích thước thực của file, hoặc truyền vào một file rỗng dưới 8 bytes, phép trừ sẽ gây ra lỗi Integer Underflow.
    

#### Phát hiện 4: Rò rỉ bộ nhớ trên đường đi xử lý lỗi (Memory Leak on Error Path - CWE-401)

- **Vị trí:**
    
    - `src/wav.c` (hàm `wav_open`): **Dòng 277** (`forgotten memory: dynamic_1_array`, `dynamic_2_array`).
        
    - `src/aiff.c` (hàm `aiff_open`): **Dòng 379** (`forgotten memory: dynamic_1_array`, `dynamic_2_array`).
        
- **Phân tích nguyên nhân gốc rễ:** Khi `subformat` nằm ngoài danh sách hỗ trợ (ví dụ phản ví dụ của ESBMC chỉ ra `subformat = 65535` hoặc `subformat = 7` với nhánh lỗi), hàm `wav_open` và `aiff_open` trả về mã lỗi và thoát ngay lập tức nhưng không gọi `free()` cho cấu trúc dữ liệu riêng (`wpriv` / `paiff`) đã được `calloc` ở đầu hàm.
    

### 2.3. Đánh giá Ưu/Nhược điểm của công cụ ESBMC qua thực nghiệm

Từ các kết quả thu được trên 4 module, nhóm rút ra các nhận định kỹ thuật phục vụ cho việc so sánh với công cụ Fuzzing (AFL++ + ASan):

1. **Ưu điểm vượt trội:**
    
    - **Tốc độ và độ chính xác toán học:** Chỉ mất chưa tới 0.3 giây trên `wav.c` và `au.c` để chứng minh sự tồn tại của lỗi chia cho 0 và tràn số nguyên, đồng thời cung cấp ngay bộ giá trị biến cụ thể trong phần `[Counterexample]` mà không cần tốn hàng giờ sinh file mồi như Fuzzing.
        
    - **Khả năng chứng minh an toàn (Soundness trong phạm vi giới hạn):** Không chỉ tìm lỗi, ESBMC còn chứng minh được những vị trí an toàn tuyệt đối (ví dụ: chứng minh các phép dịch bit tạo marker tại dòng 306, 647 của `wav.c` hoặc phép chia tại dòng 450 của `au.c` là `PASSED`).
        
2. **Hạn chế và Thách thức thực tế:**
    
    - **Tỷ lệ Cảnh báo giả (False Positives) cao khi quét cô lập:** Trong 52 lỗi báo cáo ở `wav.c`, có tới 43 lỗi là `invalid pointer dereference` do thiếu ngữ cảnh khởi tạo con trỏ `psf` từ hàm gọi cấp trên và thiếu thân hàm phụ trợ (`no body for function psf_binheader_readf`). Để khử các cảnh báo giả này, người kiểm thử buộc phải tốn công sức viết các hàm giả lập (Verification Harness) phức tạp.
        
    - **Nguy cơ Bỏ sót lỗi (False Negatives) do cờ biên dịch có điều kiện:** Trường hợp của `flac.c` (`VERIFICATION SUCCESSFUL` với 0 lỗi trên 18 thuộc tính) là minh chứng điển hình. Do toàn bộ logic giải mã FLAC nằm trong khối `#if HAVE_EXTERNAL_XIPH_LIBS`, khi quét tĩnh mặc định không kích hoạt cờ này cùng các thư viện ngoài, ESBMC chỉ quét một hàm rỗng và kết luận an toàn tuyệt đối, dẫn đến bỏ sót các lỗ hổng thực tế bên trong nhánh code bị ẩn.