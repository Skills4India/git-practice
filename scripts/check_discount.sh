#!/usr/bin/env bash
price=100
discount=$1
expected=$2

actual=$((price - discount))

if [ "$actual" -ne "$expected" ]; then
  printf "discount=%s expected=%s actual=%s\n" "$discount" "$expected" "$actual"
  exit 1
fi

printf "pass: discount=%s payable=%s\n" "$discount" "$actual" > result.txt
cat result.txt
