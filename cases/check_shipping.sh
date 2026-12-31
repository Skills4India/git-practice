#!/usr/bin/env bash
base=50
extra=10
expected=60

actual=$((base - extra))

if [ "$actual" -ne "$expected" ]; then
  printf "expected=%s actual=%s\n" "$expected" "$actual"
  exit 1
fi

printf "pass: %s\n" "$actual"
exit 0
