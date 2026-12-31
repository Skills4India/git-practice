#!/usr/bin/env bash
# Runs check_discount.sh with valid and invalid values and compares exit status and result file.
bash --version | head -n 1
sha256sum scripts/check_discount.sh
bad=0
try() {
  want=$1; file=$2; shift 2
  echo "pass: discount=99 payable=1" > result.txt
  out=$(bash scripts/check_discount.sh "$@" 2>&1); got=$?
  if [ -f result.txt ]; then have=yes; else have=no; fi
  printf 'inputs=[%s] exit=%s result_file=%s output=%s\n' "$(printf '<%s>' "$@")" "$got" "$have" "$out"
  if [ "$got" -ne "$want" ] || [ "$have" != "$file" ]; then echo "UNEXPECTED"; bad=1; fi
}
try 0 yes 10 90
try 1 no 20 79
try 0 yes 20 80
try 2 no 20 ""
try 2 no "" 80
try 2 no 20 oops
try 2 no oops 100
try 2 no 20
try 2 no
try 2 no 20 80 1
try 2 no 08 92
try 2 no -5 105
try 2 no 101 0
try 2 no 20.0 80
exit "$bad"
