#!/usr/bin/env bash
status=0
check() {
  got=$(bash src/fee.sh "$1")
  if [ "$got" = "$2" ]; then echo "PASS  seats=$1  fee=$got"
  else echo "FAIL  seats=$1  fee=$got  expected=$2"; status=1; fi
}
check 1 120
check 2 220
check 3 320
exit $status
