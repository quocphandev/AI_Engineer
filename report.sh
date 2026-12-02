#!/usr/bin/env bash
# report.sh - báo cáo nhanh từ file log.
# Dạng mỗi dòng: 2026-01-15 08:00:03 ERROR /chat status=500 latency_ms=2100
#
# Cách dùng:
#   ./report.sh app.log               # báo cáo đầy đủ
#   ./report.sh app.log ERROR         # chỉ in các dòng có mức log ERROR
#   ./report.sh app.log - 10          # báo cáo đầy đủ, lấy 10 request chậm nhất
#                                     # (dấu - nghĩa là không lọc mức log)
set -euo pipefail

if [[ $# -lt 1 || $# -gt 3 ]]; then
  echo "Cách dùng: $0 <file_log> [mức_log|-] [số_request_chậm]" >&2
  exit 2
fi

LOG="$1"
LEVEL="${2:--}"
TOP="${3:-5}"

if [[ ! -f "$LOG" ]]; then
  echo "Lỗi: không tìm thấy file '$LOG'" >&2
  exit 1
fi

if ! [[ "$TOP" =~ ^[0-9]+$ ]]; then
  echo "Lỗi: số_request_chậm phải là số nguyên, nhận được '$TOP'" >&2
  exit 2
fi

# Nếu có mức log (khác "-") thì chỉ in các dòng đó rồi thoát
if [[ "$LEVEL" != "-" ]]; then
  awk -v lv="$LEVEL" '$3 == lv' "$LOG"
  exit 0
fi

total=$(wc -l <"$LOG")
if [[ "$total" -eq 0 ]]; then
  echo "File log rỗng: $LOG"
  exit 0
fi

echo "===== BÁO CÁO LOG: $LOG ====="
echo "Tổng số dòng: $total"
echo

echo "--- 1. Số dòng theo mức log ---"
awk '{c[$3]++} END {for (k in c) print c[k], k}' "$LOG" | sort -rn
echo

echo "--- 2. Độ trễ trung bình (ms) ---"
awk '{split($6, a, "="); s += a[2]; n++} END {printf "%.1f\n", s / n}' "$LOG"
echo

echo "--- 3. $TOP request chậm nhất ---"
awk '{split($6, a, "="); print a[2], $0}' "$LOG" | sort -rn | head -n "$TOP" | cut -d' ' -f2-
echo

echo "--- 4. Số lỗi (ERROR) theo giờ ---"
errors_per_hour=$(awk '$3 == "ERROR" {print $1, substr($2, 1, 2) ":00"}' "$LOG" | sort | uniq -c)
if [[ -z "$errors_per_hour" ]]; then
  echo "(không có lỗi)"
else
  echo "$errors_per_hour"
fi
echo

echo "--- 5. Đường dẫn có nhiều lỗi nhất ---"
top_paths=$(awk '$3 == "ERROR" {print $4}' "$LOG" | sort | uniq -c | sort -rn | head -n 5)
if [[ -z "$top_paths" ]]; then
  echo "(không có lỗi)"
else
  echo "$top_paths"
fi
