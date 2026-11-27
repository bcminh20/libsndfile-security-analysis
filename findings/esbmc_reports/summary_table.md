| File mục tiêu | Hàm kiểm tra | Thời gian (s) | Lỗi phát hiện | Kết luận |
|---|---|---|---|---|
| `wav.c` | `wav_open` | 2s | ** 50 of 74 properties failed, 24 passed  | **FAILED** |
| `aiff.c` | `aiff_open` | 56s | ** 163 of 402 properties failed, 239 passed  | **FAILED** |
| `flac.c` | `flac_open` | 1s | ** 60 of 83 properties failed, 23 passed  | **FAILED** |
| `au.c` | `au_open` | 1s | ** 59 of 105 properties failed, 46 passed  | **FAILED** |
| `alaw.c` | `d2alaw_array` | 1s | ** 14 of 160 properties failed, 146 passed  | **FAILED** |
| `ulaw.c` | `d2ulaw_array` | 2s | ** 14 of 159 properties failed, 145 passed  | **FAILED** |
| `double64.c` | `double64_init` | 3s | ** 112 of 146 properties failed, 34 passed  | **FAILED** |
| `ima_adpcm.c` | `ima_reader_init` | 26s | ERROR: Out of memory  | **ERROR** |
