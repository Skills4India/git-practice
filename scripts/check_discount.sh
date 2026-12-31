#!/usr/bin/env bash
price=100
whole='^(0|[1-9][0-9]?|100)$'

rm -f result.txt || exit 2
if [ "$#" -ne 2 ] || ! [[ $1 =~ $whole && $2 =~ $whole ]]; then
  echo "invalid check: give two whole numbers from 0 to 100"
  exit 2
fi

discount=$1
expected=$2
actual=$((price - discount))

if [ "$actual" -ne "$expected" ]; then
  printf "discount=%s expected=%s actual=%s\n" "$discount" "$expected" "$actual"
  exit 1
fi

printf "pass: discount=%s payable=%s\n" "$discount" "$actual" > result.txt || exit 2
cat result.txt || exit 2
