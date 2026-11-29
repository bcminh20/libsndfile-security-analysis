# AFL++ Crash Triage - libsndfile 1.0.28

## Ket qua

- Pham vi: 56 file trong `findings/afl_crashes/`, khong tinh `decoy.txt`.
- 56/56 mau deu la FLAC (magic `fLaC`) va deu tai hien voi binary AFL++ + ASan.
- Stack signature chung: `flac_buffer_copy -> flac_read_loop -> flac_read_flac2i -> sf_readf_int`.
- So loi goc duy nhat: **1**. Cac nhan `sig-06` cua AFL++ la nhieu input mutation, khong phai 56 vulnerability.
- Phan bo hien tuong: **52 heap-buffer-overflow read**, **4 invalid/null read**; ca hai deu cung truy ve mot diem loi `target/libsndfile-1.0.28/src/flac.c:267`.

## U1 - FLAC channel-count change lam sai lech buffer

**Muc do:** High (CWE-125, out-of-bounds read); tac dong da xac nhan la crash/DoS. Khong co bang chung trong batch nay de ket luan code execution.

**Diem loi:**

- `target/libsndfile-1.0.28/src/flac.c:166-271`, ham `flac_buffer_copy`.
- Lenh loi tai dong 267: `buffer[j][pflac->bufferpos]`.
- Guard hien tai chi gioi han destination (`offset + channels > pflac->len`) va blocksize, nhung tin vao `frame->header.channels`, `frame->header.blocksize` va cac channel buffer cua decoder.
- Khi FLAC stream doi so channel giua cac frame (du lieu fuzz thuong lam stream 2-channel chuyen sang 1-channel), code van copy theo layout cu. Vi vay `buffer[j]` co the tro vao vung khong du dai hoac NULL/invalid, dan toi heap over-read hoac SEGV read 0x4.

**Bang chung ASan:**

- 52 mau: `AddressSanitizer: heap-buffer-overflow`, `READ of size 4`, summary tai `flac.c:267:41`; vung bi doc vuot la vung heap do libFLAC cap phat.
- 4 mau: `AddressSanitizer: SEGV on unknown address 0x4`, `READ`, cung tai `flac.c:267:41`.
- Tat ca 56 mau co cung first frame va cung source location; khac nhau chi o mutation va kieu bieu hien cua ASan.

## Doi chieu CVE

| CVE | Ket luan | Ly do |
|---|---|---|
| **CVE-2017-8363** | **Match chinh xac - U1** | CVE mo ta heap-based buffer over-read trong `flac_buffer_copy` cua libsndfile 1.0.28; ASan cua 52 mau trung khop stack va dong 267:41. |
| CVE-2017-8362 | Bien the lien quan, khong dem them bug goc | CVE mo ta invalid read cung trong `flac_buffer_copy`; phu hop voi 4 mau SEGV read 0x4, nhung cung mot root cause/diem loi U1. |
| CVE-2017-8361 | Khong gan cho batch nay | CVE nay la global-buffer-overflow; batch nay cho thay heap OOB read hoac null read, khong phai global overflow. |
| CVE-2017-7741 / CVE-2017-7742 | Khong gan cho batch nay | Mo ta nhom loi cu trong luong resample va cac ban truoc 1.0.28; campaign nay chay `sndfile-convert` doc FLAC va stack khop U1. |

**Ket luan CVE:** Neu bang bao cao can mot ID dai dien cho unique bug, dung **CVE-2017-8363**. Ghi chu CVE-2017-8362 la related manifestation, khong tach thanh vulnerability thu hai neu dang deduplicate theo root cause.

## Doi chieu upstream/fix

Upstream commit `fd0484aba8e51d16af1e3a880f9b8b857b385eb3` co tieu de “FLAC: Fix a buffer read overrun” va noi ro loi xay ra khi doc FLAC doi tu 2 channel sang 1 channel giua stream. Huong fix la phat hien channel-count change va dung doc voi loi, truoc khi `flac_buffer_copy` tiep tuc su dung buffer theo layout cu.

## Nguon doi chieu

- NVD: `https://nvd.nist.gov/vuln/detail/CVE-2017-8363`
- NVD: `https://nvd.nist.gov/vuln/detail/CVE-2017-8362`
- Upstream issue #233: `https://github.com/libsndfile/libsndfile/issues/233`
- Upstream fix: `https://github.com/libsndfile/libsndfile/commit/fd0484aba8e51d16af1e3a880f9b8b857b385eb3`

## Phuong phap va han che

- Binary dung de triage la `target/libsndfile-1.0.28/programs/sndfile-convert`, Build ID `b9b65f329de9026796e6e19ba8fd0977d4429798`, co ca AFL++ va ASan instrumentation.
- Tren may hien tai, binary nay yeu cau `libFLAC.so.14` khong co san; minh dung runtime libFLAC ABI-compatible trong `/tmp` de chay lai. Khong thay doi source hay binary trong repo.
- Viec gan CVE duoc xac nhan them bang stack trace upstream cong bo cho cung binary/version, cung ham va cung dong `flac.c:267:41`.
- Manifest day du 56 input va cluster nam trong `findings/afl_crash_triage.tsv`.

## Tom tat de dua vao bao cao nhom

> AFL++ thu duoc 56 crash nhung sau ASan stack triage chi con 1 unique bug: libsndfile 1.0.28 doc FLAC co channel count thay doi giua stream, sau do `flac_buffer_copy()` tai `src/flac.c:267` doc vuot bien heap. 52 mau cho heap-buffer-overflow read va 4 mau cho invalid/null read. Loi khop CVE-2017-8363; 4 invalid-read mau co the doi chieu them CVE-2017-8362 nhung khong tach thanh bug goc moi.

