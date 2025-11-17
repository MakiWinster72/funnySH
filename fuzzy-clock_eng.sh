#!/usr/bin/env bash

hour=$(date +%H)
min=$(date +%M)
hour=${hour#0}
min=${min#0}

next_hour=$(((hour + 1) % 24))

# ==== English hour name ====
hour_to_en() {
  case $1 in
  0) echo "twelve" ;;
  12) echo "twelve" ;;
  1 | 13) echo "one" ;;
  2 | 14) echo "two" ;;
  3 | 15) echo "three" ;;
  4 | 16) echo "four" ;;
  5 | 17) echo "five" ;;
  6 | 18) echo "six" ;;
  7 | 19) echo "seven" ;;
  8 | 20) echo "eight" ;;
  9 | 21) echo "nine" ;;
  10 | 22) echo "ten" ;;
  11 | 23) echo "eleven" ;;
  esac
}

hour_en=$(hour_to_en "$hour")
next_en=$(hour_to_en "$next_hour")

# ==== English Fuzzy Time ====
if [ $min -eq 0 ]; then
  fuzzy="${hour_en} o'clock"
elif [ $min -eq 15 ]; then
  fuzzy="quarter past ${hour_en}"
elif [ $min -eq 30 ]; then
  fuzzy="half past ${hour_en}"
elif [ $min -eq 45 ]; then
  fuzzy="quarter to ${next_en}"

# ==== broader fuzzy ranges ====
elif [ $min -lt 5 ]; then
  fuzzy="just after ${hour_en}"
elif [ $min -lt 10 ]; then
  fuzzy="a little past ${hour_en}"
elif [ $min -lt 20 ]; then
  fuzzy="about twenty past ${hour_en}"
elif [ $min -lt 25 ]; then
  fuzzy="almost half past ${hour_en}"
elif [ $min -lt 35 ]; then
  fuzzy="just after half past ${hour_en}"
elif [ $min -lt 40 ]; then
  fuzzy="around ${hour_en} forty"
elif [ $min -lt 50 ]; then
  fuzzy="about ten to ${next_en}"
elif [ $min -lt 57 ]; then
  fuzzy="almost ${next_en}"
else
  fuzzy="nearly ${next_en}"
fi

echo "$fuzzy"
