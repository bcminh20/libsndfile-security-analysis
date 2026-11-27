# Tổng hợp lỗi duy nhất từ ESBMC (Đã lọc báo động giả)

- **Số file report đã quét:** 8
- **Tổng vi phạm thô:** 472
- **Đã lọc (báo động giả):** 1
- **Số lỗi duy nhất còn lại:** 441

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
| **Trung bình** | `aiff.c:241` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:243` | `aiff_open` | dereference failure: invalid pointer | 2 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:246` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:257` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:258` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:261` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:264` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:265` | `aiff_open` | dereference failure: invalid pointer | 2 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:267` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:270` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:271` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:272` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:273` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:274` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:277` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:282` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:283` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:286` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:287` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:289` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:322` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:323` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:328` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:329` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:334` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:335` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:339` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:364` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:365` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:371` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:372` | `aiff_open` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:406` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:409` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:412` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:413` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:421` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:950` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:953` | `aiff_read_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1161` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1163` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1166` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1170` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1171` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1172` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1173` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1178` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1179` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1181` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1182` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1188` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1189` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1194` | `aiff_rewrite_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1223` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1228` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1242` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1249` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1254` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1255` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1257` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1259` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1266` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1273` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1280` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1287` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1294` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1301` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1308` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1318` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1325` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1332` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1339` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1346` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1353` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1360` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1370` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1380` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1390` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1400` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1407` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1414` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1415` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1418` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1427` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1430` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1432` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1439` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1440` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1443` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1450` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1451` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1460` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1462` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1469` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1470` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1478` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1480` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1485` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1486` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1494` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1496` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1501` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1502` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1512` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1513` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1516` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1518` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1523` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1529` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1531` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1543` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1545` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1555` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1557` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1569` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1570` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1573` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1575` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1580` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1586` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1587` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1591` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1594` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1595` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1598` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1601` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1602` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1604` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1605` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1609` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1610` | `aiff_write_header` | dereference failure: invalid pointer | 2 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1613` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1614` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1617` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1619` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1620` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1622` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1623` | `aiff_write_header` | dereference failure: invalid pointer | 2 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1625` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1628` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1632` | `aiff_write_header` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1673` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1676` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1679` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1681` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1682` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1686` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1690` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1694` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `aiff.c:1698` | `aiff_write_strings` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `alaw.c:349` | `d2alaw_array` | dereference failure: invalid pointer | 1 | `alaw_d2alaw_array_report.txt` |
| **Trung bình** | `alaw.c:350` | `d2alaw_array` | dereference failure: invalid pointer | 2 | `alaw_d2alaw_array_report.txt` |
| **Trung bình** | `alaw.c:352` | `d2alaw_array` | dereference failure: invalid pointer | 2 | `alaw_d2alaw_array_report.txt` |
| **Trung bình** | `au.c:109` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:114` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:117` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:119` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:120` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:121` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:122` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:123` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:124` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:127` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:129` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:132` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:134` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:166` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:171` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:176` | `au_open` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:203` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:216` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:218` | `au_write_header` | dereference failure: invalid pointer | 2 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:221` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:222` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:228` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:236` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:239` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:241` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:243` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:245` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:247` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:250` | `au_write_header` | dereference failure: invalid pointer | 2 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:253` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:255` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:256` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:258` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:263` | `au_write_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:300` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:306` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:315` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:320` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:321` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:324` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:326` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:327` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:331` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:336` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:337` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:339` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:340` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:342` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:343` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:346` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:347` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:348` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:349` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `au.c:353` | `au_read_header` | dereference failure: invalid pointer | 1 | `au_au_open_report.txt` |
| **Trung bình** | `double64.c:94` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:95` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:101` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:103` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:104` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:106` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:107` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:108` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:109` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:110` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:114` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:115` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:116` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:117` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:118` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:122` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:123` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:124` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:125` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:126` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:130` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:131` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:132` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:133` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:134` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:139` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:140` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:141` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:142` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:143` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:147` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:148` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:149` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:150` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:151` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:155` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:156` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:157` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:158` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:159` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:163` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:164` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:165` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:166` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:167` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:174` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:175` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:177` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:178` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:179` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:180` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:181` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:185` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:186` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:187` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:188` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:189` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:193` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:194` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:195` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:196` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:197` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:201` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:202` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:203` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:204` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:205` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:210` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:211` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:212` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:213` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:214` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:218` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:219` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:220` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:221` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:222` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:226` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:227` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:228` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:229` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:230` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:234` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:235` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:236` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:237` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:238` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:245` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:246` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:250` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:252` | `double64_init` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `double64.c:466` | `double64_get_capability` | dereference failure: invalid pointer | 1 | `double64_double64_init_report.txt` |
| **Trung bình** | `flac.c:668` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:673` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:676` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:681` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:683` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:684` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:687` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:688` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:690` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:699` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:702` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:703` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:705` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:706` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:707` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:709` | `flac_open` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:760` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:768` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:769` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:775` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:791` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:792` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:793` | `flac_enc_init` | dereference failure: invalid pointer | 2 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:796` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:797` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:801` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:802` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:806` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:811` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:812` | `flac_enc_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:821` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:824` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:825` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:826` | `flac_read_header` | dereference failure: invalid pointer | 2 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:829` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:831` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:834` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:838` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:841` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:842` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:845` | `flac_read_header` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:885` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:888` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:889` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:890` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:891` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:892` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:895` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:896` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:897` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:898` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:899` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:902` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:903` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `flac.c:905` | `flac_init` | dereference failure: invalid pointer | 1 | `flac_flac_open_report.txt` |
| **Trung bình** | `string.c:93` | `strlen` | dereference failure: invalid pointer | 1 | `aiff_aiff_open_report.txt` |
| **Trung bình** | `ulaw.c:850` | `d2ulaw_array` | dereference failure: invalid pointer | 1 | `ulaw_d2ulaw_array_report.txt` |
| **Trung bình** | `ulaw.c:851` | `d2ulaw_array` | dereference failure: invalid pointer | 2 | `ulaw_d2ulaw_array_report.txt` |
| **Trung bình** | `ulaw.c:853` | `d2ulaw_array` | dereference failure: invalid pointer | 2 | `ulaw_d2ulaw_array_report.txt` |
| **Trung bình** | `wav.c:165` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:168` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:170` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:179` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:181` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:182` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:187` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:191` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:194` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:197` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:198` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:200` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:201` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:202` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:203` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:204` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:208` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:215` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:216` | `wav_open` | dereference failure: invalid pointer | 2 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:218` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:221` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:222` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:225` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:226` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:273` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:274` | `wav_open` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:291` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:294` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:300` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:306` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:624` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:627` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:630` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:637` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:639` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:641` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:652` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:654` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:655` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:656` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Trung bình** | `wav.c:658` | `wav_read_header` | dereference failure: invalid pointer | 1 | `wav_wav_open_report.txt` |
| **Thấp** | `rint.c:22` | `lrint` | floating-point conversion out of range of signedbv on typecast | 2 | `alaw_d2alaw_array_report.txt, ulaw_d2ulaw_array_report.txt` |
