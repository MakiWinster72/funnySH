#!/usr/bin/env bash

hour=$(date +%H)
min=$(date +%M)
hour=${hour#0}
min=${min#0}

next_hour=$(((hour + 1) % 24))

hour_to_cn() {
  case $1 in
  0) echo "零点" ;;
  12) echo "十二点" ;;
  1 | 13) echo "一点" ;;
  2 | 14) echo "二点" ;;
  3 | 15) echo "三点" ;;
  4 | 16) echo "四点" ;;
  5 | 17) echo "五点" ;;
  6 | 18) echo "六点" ;;
  7 | 19) echo "七点" ;;
  8 | 20) echo "八点" ;;
  9 | 21) echo "九点" ;;
  10 | 22) echo "十点" ;;
  11 | 23) echo "十一点" ;;
  esac
}

hour_cn=$(hour_to_cn $hour)
next_cn=$(hour_to_cn $next_hour)

# ==== 自定义时间 ====
# if [ $hour -eq 13 ] && [ $min -eq 20 ]; then
#   fuzzy="该上课了"
# elif [ $hour -ge 1 ] && [ $hour -le 3 ]; then
#   fuzzy="为什么还不睡觉？"
# else

# ==== 0/15/30/45 ====
if [ $min -eq 0 ]; then
  fuzzy="${hour_cn}"
elif [ $min -eq 15 ]; then
  fuzzy="${hour_cn}一刻"
elif [ $min -eq 30 ]; then
  fuzzy="${hour_cn}半"
elif [ $min -eq 45 ]; then
  fuzzy="${hour_cn}三刻"

# ==== FuzzyTime ====
elif [ $min -lt 5 ]; then
  fuzzy="${hour_cn}刚过"
elif [ $min -lt 10 ]; then
  fuzzy="${hour_cn}过了有几分钟了"
elif [ $min -lt 20 ]; then
  fuzzy="现在大约是${hour_cn}十几分"
elif [ $min -lt 25 ]; then
  fuzzy="很快到${hour_cn}半了"
elif [ $min -lt 35 ]; then
  fuzzy="现在是${hour_cn}半多点"
elif [ $min -lt 45 ]; then
  fuzzy="${hour_cn}四十几分"
elif [ $min -lt 53 ]; then
  fuzzy="${hour_cn}五十分左右"
elif [ $min -lt 57 ]; then
  fuzzy="还有几分钟就到${next_cn}了"
else
  fuzzy="马上到${next_cn}"
fi

# ==== 0/15/30/45 ====
if [ $min -eq 0 ]; then
  fuzzy="${hour_cn}"
elif [ $min -eq 15 ]; then
  fuzzy="${hour_cn}一刻"
elif [ $min -eq 30 ]; then
  fuzzy="${hour_cn}半"
elif [ $min -eq 45 ]; then
  fuzzy="${hour_cn}三刻"

# ==== FuzzyTime ====
elif [ $min -lt 5 ]; then
  fuzzy="${hour_cn}刚过"
elif [ $min -lt 10 ]; then
  fuzzy="${hour_cn}过了有几分钟了"
elif [ $min -lt 20 ]; then
  fuzzy="现在大约是${hour_cn}十几分"
elif [ $min -lt 25 ]; then
  fuzzy="很快到${hour_cn}半了"
elif [ $min -lt 35 ]; then
  fuzzy="现在是${hour_cn}半多点"
elif [ $min -lt 45 ]; then
  fuzzy="${hour_cn}四十几分"
elif [ $min -lt 53 ]; then
  fuzzy="${hour_cn}五十分左右"
elif [ $min -lt 57 ]; then
  fuzzy="还有几分钟就到${next_cn}了"
else
  fuzzy="马上到${next_cn}"
fi

echo "$fuzzy"
