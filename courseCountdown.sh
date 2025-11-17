#!/bin/bash

countdown() {
  local now=$(date +%s)
  local target=$(date -d "$1" +%s)
  local diff=$(((target - now) / 60))
  ((diff >= 0)) && echo "还有${diff}分钟$2" && exit 0
}

now=$(date +%H:%M)

# 早上 8 点前不输出
[[ "$now" < "08:00" ]] && exit 0

# ---------- 上午 ----------
[[ "$now" < "08:45" ]] && countdown "08:45" "到课间"
[[ "$now" < "08:55" ]] && countdown "08:55" "上课"
[[ "$now" < "09:40" ]] && countdown "09:40" "下课"
[[ "$now" < "10:00" ]] && countdown "10:00" "上课"
[[ "$now" < "10:45" ]] && countdown "10:45" "到课间"
[[ "$now" < "10:55" ]] && countdown "10:55" "上课"
[[ "$now" < "11:40" ]] && countdown "11:40" "放学"

# ---------- 中午休息 ----------
[[ "$now" < "13:30" && "$now" > "11:40" ]] && echo "Take ur time" && exit 0

# ---------- 下午上课 ----------
[[ "$now" < "14:10" && "$now" > "13:30" ]] && countdown "14:10" "上课"
[[ "$now" < "14:55" ]] && countdown "14:55" "到课间"
[[ "$now" < "15:05" ]] && countdown "15:05" "上课"
[[ "$now" < "15:50" ]] && countdown "15:50" "下课"
[[ "$now" < "16:10" ]] && countdown "16:10" "上课"
[[ "$now" < "16:55" ]] && countdown "16:55" "到课间"
[[ "$now" < "17:05" ]] && countdown "17:05" "上课"
[[ "$now" < "17:50" ]] && countdown "17:50" "放学"

# ---------- 晚上 ----------
[[ "$now" < "18:40" ]] && exit 0
[[ "$now" < "19:25" ]] && countdown "19:25" "到课间"
[[ "$now" < "19:35" ]] && countdown "19:35" "上课"
[[ "$now" < "20:20" ]] && countdown "20:20" "下课"
[[ "$now" < "20:30" ]] && countdown "20:30" "上课"
[[ "$now" < "21:15" ]] && countdown "21:15" "放学"

exit 0
