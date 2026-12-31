#!/usr/bin/env bash
# Checks the discounted price against the expected value.
script_dir="$(cd "$(dirname "$0")" && pwd)"
price=100
discount=10
actual=$((price - discount))
expected="$(cat "$script_dir/expected.txt")"

if [ "$actual" -eq "$expected" ]; then
  echo "PASS: discounted price is $actual"
else
  echo "FAIL: expected $expected but got $actual"
  exit 1
fi
