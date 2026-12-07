# Security Analysis of `libsndfile` v1.0.28

An empirical source code security evaluation of **`libsndfile` v1.0.28** comparing **Dynamic Analysis (AFL++ + AddressSanitizer)** and **Static Formal Verification (ESBMC with Bitwuzla SMT)**, complete with PoC minimization, root-cause debugging, security patching, and automated regression verification.

---

## 1. Executive Summary

| Metric / Dimension | Dynamic Track (AFL++ + ASan) | Static Track (ESBMC — Bitwuzla 0.9.0) |
| :--- | :--- | :--- |
| **Target** | `programs/sndfile-convert` (static ASan build) | 7 core C modules (`wav`, `aiff`, `flac`, `au`, `alaw`, `ulaw`, `double64`) |
| **Execution Cost** | 18 wall-clock hrs × 4 cores (72 CPU-hrs, 105M execs) | Milliseconds to 180s/function (`alaw.c:350` solved in `0.010s`) |
| **Raw Findings** | 56 FLAC crashes (15.69% coverage, 99.95% stability) | 472 raw violations (441 unique; ~90.2% `invalid pointer` FPs) |
| **Confirmed Bugs** | **CVE-2017-8363** (+ **CVE-2017-8362** manifestation)<br>+ Stale `pflac->frame` heap over-read (`U1b`) | **CVE-2017-14245** (`alaw.c:350`)<br>**CVE-2017-14246** (`ulaw.c:851`)<br>**CVE-2017-14634** (`double64.c:252`) |
| **Post-Patch Verification** | **58/58 PASS** (`exit=0`, 0 crashes / 0 ASan errors) | **100% target properties PASSED** (`alaw`, `ulaw`, `double64` harness) |

**Key Takeaway:** The vulnerability sets discovered by AFL++ and ESBMC are **completely disjoint**, proving their direct complementarity. AFL++ + ASan crossed external library boundaries (`libFLAC` callbacks) with 0% false positives, while ESBMC mathematically proved codec bounds and division-by-zero bugs in milliseconds on code paths never exercised by default CLI fuzzing.

---

## 2. Repository Structure

```text
libsndfile-security-analysis/
├── scripts/
│   ├── build_asan.sh                 # Static instrumented build (afl-clang-fast + ASan)
│   ├── run_afl.sh                    # Single-core AFL++ sanity run
│   ├── run_afl_parallel.sh           # 4-core parallel AFL++ campaign (-M main, -S s1..s3)
│   ├── run_esbmc.sh                  # Automated ESBMC scan across core C modules
│   ├── parse_esbmc_reports.py        # Regex parser, deduplicator & FP filter -> Markdown
│   ├── 01_minimize_and_repro.sh      # afl-tmin PoC minimization + symbolized ASan logging
│   ├── 02_apply_patches.sh           # Applies all 4 security patches & exports diffs (--revert supported)
│   ├── 03_verify_regression.sh       # Full dynamic (58 samples) & static (ESBMC) regression suite
│   └── esbmc_double64_harness.c      # Driver harness eliminating invalid-pointer FPs in double64_init
├── seeds/                            # Multi-format seed corpus (WAV, AIFF, AU, FLAC, OGG)
├── patches/
│   ├── 01_fix_cve_2017_8363_flac.patch
│   ├── 02_fix_cve_2017_14245_alaw.patch
│   ├── 03_fix_cve_2017_14246_ulaw.patch
│   └── 04_fix_cve_2017_14634_double64.patch
├── findings/
│   ├── afl_crashes/                  # 56 deduplicated-name crash files from 4 AFL++ instances
│   ├── afl_campaign_stats.txt        # afl-whatsup summary (105M execs, 1,613 execs/s)
│   ├── afl_crash_triage.md           # Stack-trace clustering & CVE mapping
│   ├── poc_minimized/                # Minimized FLAC PoCs (poc_u1_heap_oob.flac, poc_u1_segv_0x4.flac)
│   ├── asan_logs/                    # Symbolized ASan traces + SHA-256 checksums
│   ├── esbmc_reports/                # Raw ESBMC logs, summary_table.md & filtered_bugs.md
│   ├── esbmc_reports_after_patch/    # Post-patch ESBMC verification proofs
│   └── regression_dynamic_report.txt # Dynamic regression results (58/58 PASS)
└── docs/
    └── final_presentation/           # Progress & final presentation slides
```

> **Note:** `target/` (source tree & binaries) and `afl_out/` (large fuzzing queues) are excluded via `.gitignore` to keep the repository lightweight and reproducible.

---

## 3. Methodology & Engineering Rationale

### 3.1 Dynamic Analysis (AFL++ + AddressSanitizer)
* **Build (`scripts/build_asan.sh`):** Compiled with `CC=afl-clang-fast`, `AFL_USE_ASAN=1`, `-g -O1 -fno-omit-frame-pointer` (preserves accurate stack traces without aggressive inlining), `-Wno-error=implicit-function-declaration` (compatibility with Clang on legacy 2017 C code), and `--disable-shared` (static linking avoids dynamic loader overhead and guarantees instrumented `libsndfile` execution).
* **Fuzzing (`scripts/run_afl_parallel.sh`):** Ran 1 main (`-M main`) + 3 secondary (`-S s1..s3`) instances with `-m none` (required for ASan virtual shadow memory) and output redirected to `/dev/shm` RAM disk to eliminate disk I/O bottlenecks.
* **ASan Runtime Flags:** `ASAN_OPTIONS="abort_on_error=1:symbolize=0:detect_leaks=0"` during fuzzing forces immediate `SIGABRT` (`sig:06`) for AFL++ crash detection while maximizing throughput; `symbolize=1` is re-enabled during triage.

### 3.2 Static Formal Verification (ESBMC)
* **Configuration (`scripts/run_esbmc.sh`):** Function-level Bounded Model Checking using `--overflow-check`, `--no-align-check`, `--multi-property` (prevents early halting on pointer FPs so real bounds/div-by-0 bugs are reached), `--unwind 5`, `--no-unwinding-assertions`, `--timeout 180`, and `--memlimit 4g`.
* **False Positive Handling:** Disabled `--memory-leak-check` (as `*_open` functions intentionally allocate `psf->codec_data` freed later in `sf_close()`). Filtered ~90.2% `dereference failure: invalid pointer` alerts caused by unallocated `SF_PRIVATE *psf` in direct `--function` scans, followed by manual C source verification.

---

## 4. Confirmed Vulnerabilities & Triage Results

| ID | Tool | Location | Vulnerability Type | CVE Mapping | Verdict |
| :---: | :--- | :--- | :--- | :--- | :--- |
| **U1a** | AFL++ + ASan | `src/flac.c:267` (`flac_buffer_copy`) | Heap-buffer-overflow / SEGV 0x4 (CWE-125) — mid-stream channel count switch | **CVE-2017-8363** *(+ CVE-2017-8362)* | **Confirmed TP** (29/58 samples) |
| **U1b** | AFL++ + ASan + GDB | `src/flac.c:267` / `931` (`flac_read_loop`) | Heap-buffer-overflow (CWE-125) — stale `pflac->frame` reused after failed `process_single()` | Unpatched in v1.0.28 | **Confirmed TP** (29/58 samples) |
| **S1** | ESBMC (Bitwuzla) | `src/alaw.c:350, 352` (`d2alaw_array`) | Array bounds violated on `alaw_encode[2049]` (CWE-125) — unchecked `lrint()` index | **CVE-2017-14245** | **Confirmed TP** (0.010s) |
| **S2** | ESBMC (Bitwuzla) | `src/ulaw.c:851, 853` (`d2ulaw_array`) | Array bounds violated on `ulaw_encode` (CWE-125) — twin OOB read | **CVE-2017-14246** | **Confirmed TP** |
| **S3** | ESBMC (Bitwuzla) | `src/double64.c:252` (`double64_init`) | Division by zero (CWE-369) — `8 * channels` overflows 32-bit `blockwidth` to 0 | **CVE-2017-14634** | **Confirmed TP** (Issue #318) |
| **FP1** | ESBMC (Bitwuzla) | `src/wav.c:656, 658` (`wav_read_header`) | Division by zero | *None* | **False Positive** (guarded by `if (psf->blockwidth)` at line 654) |

---

## 5. Patching & Regression Verification

### 5.1 Dynamic Regression Discovery (`29/58` $\rightarrow$ `58/58` PASS)
1. **Round 1 Patch (`U1a` only):** Adding the upstream channel-count guard in `flac_buffer_copy()` resolved **29/58** samples (including `poc_u1_segv_0x4.flac`), while **29/58** samples (including `poc_u1_heap_oob.flac`) still crashed with `exit=134` at the exact same line.
2. **GDB Root-Cause Analysis:** Breaking at `__asan_report_load4` revealed `psf->sf.channels == frame->header.channels == 1`, `frame->header.blocksize == 49`, `pflac->bufferpos == 1`, and `wbuffer != rbuffer`. When `FLAC__stream_decoder_process_single()` failed mid-frame, `libFLAC` had already overwritten `frame->header.blocksize` without reallocating the 20-byte `wbuffer`, and `flac_read_loop()` exited without clearing `pflac->frame = NULL`.
3. **Round 2 Patch (`U1a` + `U1b`):** Clearing `pflac->frame = NULL` before `FLAC__stream_decoder_process_single()` and returning `FLAC__STREAM_DECODER_WRITE_STATUS_ABORT` on error in `sf_flac_write_callback()` achieved **58/58 PASS (`exit=0`), 0 crashes / 0 ASan errors**.

### 5.2 Static Regression Verification (ESBMC)
* **`alaw.c::d2alaw_array` (`02_fix_cve_2017_14245_alaw.patch`):** Added `isfinite()` check and index clamping to `[0, ARRAY_LEN(alaw_encode) - 1]`. Post-patch ESBMC confirmed **4/4 `array bounds violated` PASSED** (`0.787s`).
* **`ulaw.c::d2ulaw_array` (`03_fix_cve_2017_14246_ulaw.patch`):** Applied identical `isfinite()` and bounds clamping. Post-patch ESBMC confirmed **4/4 `array bounds violated` PASSED** (`2.213s`).
* **`double64.c::double64_init` (`04_fix_cve_2017_14634_double64.patch`):** Added `psf->sf.channels > SF_MAX_CHANNELS` and `psf->blockwidth <= 0` guards. Verified via `scripts/esbmc_double64_harness.c`: **`division by zero` PASSED** and **93/93 pointer checks PASSED (0 `invalid pointer`)** (`0.726s`).

---

## 6. How to Reproduce

### Prerequisites (Ubuntu / Kali Linux / WSL2)
```bash
sudo apt update && sudo apt install -y \
  build-essential autoconf automake libtool pkg-config \
  libflac-dev libogg-dev libvorbis-dev \
  afl++ gdb python3
# Ensure ESBMC (v8.6.0+) is installed and available in PATH
```

### Step 1: Download Target Source & Build with ASan
```bash
mkdir -p target && cd target
wget https://github.com/libsndfile/libsndfile/releases/download/v1.0.28/libsndfile-1.0.28.tar.gz
tar -xzf libsndfile-1.0.28.tar.gz && cd ..

./scripts/build_asan.sh
```

### Step 2: Run Dynamic Fuzzing & Static Verification
```bash
# Dynamic: 4-core parallel AFL++ campaign
./scripts/run_afl_parallel.sh

# Static: ESBMC scan + automated false-positive filtering
./scripts/run_esbmc.sh
./scripts/parse_esbmc_reports.py
```

### Step 3: Minimize PoCs, Apply Patches & Verify Regression
```bash
# 1. Minimize PoCs & capture symbolized ASan logs (run BEFORE patching)
./scripts/01_minimize_and_repro.sh

# 2. Apply all 4 security patches & generate unified diffs in patches/
./scripts/02_apply_patches.sh

# 3. Rebuild and run full dynamic (58 samples) + static (ESBMC) regression suite
./scripts/03_verify_regression.sh

# (Optional) Revert target/libsndfile-1.0.28/src/* back to original unpatched source
./scripts/02_apply_patches.sh --revert
```