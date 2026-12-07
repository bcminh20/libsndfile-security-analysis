# Tổng hợp lỗi duy nhất từ ESBMC (Đã lọc báo động giả)

- **Số file report đã quét:** 7
- **Tổng vi phạm thô:** 472
- **Đã lọc (báo động giả NULL / invalid pointer):** 412 (87.3%)
- **Số vi phạm duy nhất còn lại:** 43

| Mức ưu tiên | Vị trí (`file:line`) | Hàm | Loại vi phạm | Số lần lặp | Nguồn report |
| :--- | :--- | :--- | :--- | :---: | :--- |
| **Rất cao** | `alaw.c:350` | `d2alaw_array` | array bounds violated: array `alaw_encode' lower bound | 1 | `alaw_d2alaw_array_report.txt` |
| **Rất cao** | `alaw.c:350` | `d2alaw_array` | array bounds violated: array `alaw_encode' upper bound | 1 | `alaw_d2alaw_array_report.txt` |
| **Rất cao** | `alaw.c:352` | `d2alaw_array` | array bounds violated: array `alaw_encode' lower bound | 1 | `alaw_d2alaw_array_report.txt` |
| **Rất cao** | `alaw.c:352` | `d2alaw_array` | array bounds violated: array `alaw_encode' upper bound | 1 | `alaw_d2alaw_array_report.txt` |
| **Rất cao** | `double64.c:252` | `double64_init` | division by zero | 1 | `double64_double64_init_report.txt` |
| **Rất cao** | `ulaw.c:851` | `d2ulaw_array` | array bounds violated: array `ulaw_encode' lower bound | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Rất cao** | `ulaw.c:851` | `d2ulaw_array` | array bounds violated: array `ulaw_encode' upper bound | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Rất cao** | `ulaw.c:853` | `d2ulaw_array` | array bounds violated: array `ulaw_encode' lower bound | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Rất cao** | `ulaw.c:853` | `d2ulaw_array` | array bounds violated: array `ulaw_encode' upper bound | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Rất cao** | `wav.c:656` | `wav_read_header` | division by zero | 1 | `wav_wav_open_report.txt` |
| **Rất cao** | `wav.c:658` | `wav_read_header` | division by zero | 1 | `wav_wav_open_report.txt` |
| **Cao** | `aiff.c:1166` | `aiff_rewrite_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1170` | `aiff_rewrite_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1178` | `aiff_rewrite_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1188` | `aiff_rewrite_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1189` | `aiff_rewrite_header` | arithmetic overflow on add | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1254` | `aiff_write_header` | arithmetic overflow on mul | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1418` | `aiff_write_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1427` | `aiff_write_header` | arithmetic overflow on sub | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `aiff.c:1614` | `aiff_write_header` | arithmetic overflow on add | 1 | `aiff_aiff_open_report.txt` |
| **Cao** | `alaw.c:348` | `d2alaw_array` | arithmetic overflow on sub | 1 | `alaw_d2alaw_array_report.txt` |
| **Cao** | `alaw.c:350` | `d2alaw_array` | arithmetic overflow on floating-point ieee_mul | 1 | `alaw_d2alaw_array_report.txt` |
| **Cao** | `alaw.c:352` | `d2alaw_array` | arithmetic overflow on floating-point ieee_mul | 1 | `alaw_d2alaw_array_report.txt` |
| **Cao** | `alaw.c:352` | `d2alaw_array` | arithmetic overflow on neg | 1 | `alaw_d2alaw_array_report.txt` |
| **Cao** | `au.c:134` | `au_open` | arithmetic overflow on mul | 1 | `au_au_open_report.txt` |
| **Cao** | `au.c:337` | `au_read_header` | arithmetic overflow on sub | 1 | `au_au_open_report.txt` |
| **Cao** | `au.c:340` | `au_read_header` | arithmetic overflow on sub | 1 | `au_au_open_report.txt` |
| **Cao** | `double64.c:104` | `double64_init` | arithmetic overflow on add | 8 | `double64_double64_init_report.txt` |
| **Cao** | `double64.c:175` | `double64_init` | arithmetic overflow on add | 8 | `double64_double64_init_report.txt` |
| **Cao** | `double64.c:246` | `double64_init` | arithmetic overflow on sub | 2 | `double64_double64_init_report.txt` |
| **Cao** | `double64.c:252` | `double64_init` | arithmetic overflow on div | 1 | `double64_double64_init_report.txt` |
| **Cao** | `flac.c:903` | `flac_init` | arithmetic overflow on sub | 2 | `flac_flac_open_report.txt` |
| **Cao** | `ulaw.c:849` | `d2ulaw_array` | arithmetic overflow on sub | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Cao** | `ulaw.c:851` | `d2ulaw_array` | arithmetic overflow on floating-point ieee_mul | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Cao** | `ulaw.c:853` | `d2ulaw_array` | arithmetic overflow on floating-point ieee_mul | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Cao** | `ulaw.c:853` | `d2ulaw_array` | arithmetic overflow on neg | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Cao** | `wav.c:191` | `wav_open` | arithmetic overflow on mul | 1 | `wav_wav_open_report.txt` |
| **Cao** | `wav.c:208` | `wav_open` | arithmetic overflow on mul | 1 | `wav_wav_open_report.txt` |
| **Cao** | `wav.c:655` | `wav_read_header` | arithmetic overflow on sub | 1 | `wav_wav_open_report.txt` |
| **Cao** | `wav.c:656` | `wav_read_header` | arithmetic overflow on sub | 1 | `wav_wav_open_report.txt` |
| **Cao** | `wav.c:656` | `wav_read_header` | arithmetic overflow on div | 1 | `wav_wav_open_report.txt` |
| **Cao** | `wav.c:658` | `wav_read_header` | arithmetic overflow on div | 1 | `wav_wav_open_report.txt` |
| **Thấp** | `rint.c:22` | `lrint` | floating-point conversion out of range of signedbv on typecast | 2 | `alaw_d2alaw_array_report.txt, ulaw_d2ulaw_array_report.txt` |
