#!/usr/bin/env bash
price=100
discount=20
expected=80

actual=$((price - discount + 1))

if [ "$actual" -ne "$expected" ]; then
  printf "expected=%s actual=%s\n" "$expected" "$actual"
  exit 1
fi

printf "pass: %s\n" "$actual"
exit 0
