#!/usr/bin/env python3
import argparse
import glob
import os
import re
from collections import OrderedDict

# Các mẫu báo động giả phổ biến khi chạy ESBMC trực tiếp không qua harness
FALSE_POSITIVE_PATTERNS = [
    r"NULL pointer",
    r"dereference failure:\s*invalid pointer",
    r"forgotten memory",
    r"unwinding assertion",
    r"invalidated dynamic object",
]

# Mức độ ưu tiên để sắp xếp bảng kết quả
PRIORITY_RULES = [
    (1, "Rất cao", [r"array bounds", r"division by zero", r"buffer overflow", r"out of bounds"]),
    (2, "Cao", [r"overflow", r"shift"]),
    (3, "Trung bình", [r"freed", r"dereference failure"]),
]

# Khớp khối Violated property của ESBMC (hỗ trợ có hoặc không có 'column')
VIOLATION_RE = re.compile(
    r"Violated property:\s*\n"
    r"\s*file\s+(?P<file>\S+)\s+line\s+(?P<line>\d+)(?:\s+column\s+\d+)?\s+function\s+(?P<func>\S+)\s*\n"
    r"\s*(?P<prop>[^\n]+)",
    re.MULTILINE,
)


def is_false_positive(prop_text: str) -> bool:
    return any(re.search(pat, prop_text, re.IGNORECASE) for pat in FALSE_POSITIVE_PATTERNS)


def classify_priority(prop_text: str):
    for rank, label, patterns in PRIORITY_RULES:
        if any(re.search(pat, prop_text, re.IGNORECASE) for pat in patterns):
            return rank, label
    return 4, "Thấp"


def parse_reports(report_dir: str, include_fp: bool = False, exclude_keywords=None):
    exclude_keywords = exclude_keywords or []
    all_files = sorted(glob.glob(os.path.join(report_dir, "*_report.txt")))
    report_files = [
        p for p in all_files
        if not any(kw.lower() in os.path.basename(p).lower() for kw in exclude_keywords)
    ]

    unique_bugs = OrderedDict()
    total_raw = 0
    total_filtered = 0

    for report_path in report_files:
        report_name = os.path.basename(report_path)
        with open(report_path, "r", encoding="utf-8", errors="ignore") as f:
            content = f.read()

        for m in VIOLATION_RE.finditer(content):
            total_raw += 1
            src_file = os.path.basename(m.group("file"))
            line_no = int(m.group("line"))
            func_name = m.group("func").strip()
            prop = m.group("prop").strip().replace("|", "-")

            if not include_fp and is_false_positive(prop):
                total_filtered += 1
                continue

            key = (src_file, line_no, func_name, prop)
            if key not in unique_bugs:
                rank, label = classify_priority(prop)
                unique_bugs[key] = {
                    "rank": rank,
                    "priority": label,
                    "file": src_file,
                    "line": line_no,
                    "func": func_name,
                    "prop": prop,
                    "count": 1,
                    "reports": {report_name},
                }
            else:
                unique_bugs[key]["count"] += 1
                unique_bugs[key]["reports"].add(report_name)

    sorted_bugs = sorted(
        unique_bugs.values(),
        key=lambda x: (x["rank"], x["file"], x["line"]),
    )
    return sorted_bugs, len(report_files), total_raw, total_filtered


def write_markdown(bugs, out_path: str, num_files: int, total_raw: int, total_filtered: int):
    fp_ratio = (total_filtered / total_raw * 100.0) if total_raw else 0.0
    lines = [
        "# Tổng hợp lỗi duy nhất từ ESBMC (Đã lọc báo động giả)",
        "",
        f"- **Số file report đã quét:** {num_files}",
        f"- **Tổng vi phạm thô:** {total_raw}",
        f"- **Đã lọc (báo động giả NULL / invalid pointer):** {total_filtered} ({fp_ratio:.1f}%)",
        f"- **Số vi phạm duy nhất còn lại:** {len(bugs)}",
        "",
        "| Mức ưu tiên | Vị trí (`file:line`) | Hàm | Loại vi phạm | Số lần lặp | Nguồn report |",
        "| :--- | :--- | :--- | :--- | :---: | :--- |",
    ]

    for b in bugs:
        loc = f"`{b['file']}:{b['line']}`"
        func = f"`{b['func']}`"
        reps = ", ".join(sorted(b["reports"]))
        lines.append(
            f"| **{b['priority']}** | {loc} | {func} | {b['prop']} | {b['count']} | `{reps}` |"
        )

    if not bugs:
        lines.append("| - | - | - | *Không có lỗi nào sau khi lọc* | 0 | - |")

    with open(out_path, "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")


def main():
    parser = argparse.ArgumentParser(description="Lọc và tổng hợp báo cáo ESBMC sang Markdown.")
    parser.add_argument(
        "-d", "--dir",
        default="findings/esbmc_reports",
        help="Thư mục chứa các file *_report.txt (mặc định: findings/esbmc_reports)",
    )
    parser.add_argument(
        "-o", "--output",
        default="findings/esbmc_reports/filtered_bugs.md",
        help="Đường dẫn file Markdown đầu ra",
    )
    parser.add_argument(
        "--exclude",
        nargs="*",
        default=["ima_adpcm"],
        help="Bỏ qua các file report chứa từ khóa (mặc định: ima_adpcm)",
    )
    parser.add_argument(
        "--include-all",
        action="store_true",
        help="Không lọc báo động giả (giữ toàn bộ để đối chiếu)",
    )
    args = parser.parse_args()

    bugs, num_files, total_raw, total_filtered = parse_reports(
        args.dir, args.include_all, args.exclude
    )
    write_markdown(bugs, args.output, num_files, total_raw, total_filtered)

    print(
        f"[+] Đã quét {num_files} file report | Thô: {total_raw} | "
        f"Lọc bỏ: {total_filtered} | Duy nhất còn lại: {len(bugs)}"
    )
    print(f"[+] Đã xuất bảng Markdown tại: {args.output}")


if __name__ == "__main__":
    main()