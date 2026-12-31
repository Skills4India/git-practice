#!/usr/bin/env bash
# The approved registration fee for this release is 100.
expected=100
fee="$(cat app/fee.txt)"

if [ "$fee" -eq "$expected" ]; then
  echo "PASS: registration fee is $fee"
else
  echo "FAIL: expected $expected but app/fee.txt has $fee"
  exit 1
fi
