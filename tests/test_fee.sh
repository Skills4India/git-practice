#!/usr/bin/env bash
tool=$1
status=0
check() {
  got=$(bash "$tool" "$1" 2>/dev/null)
  code=$?
  if [ "$got" = "$2" ] && [ "$code" = "$3" ]; then
    echo "PASS  input=$1  fee=$got  exit=$code"
  else
    echo "FAIL  input=$1  fee=$got  exit=$code"
    status=1
  fi
}
check 1 120 0
check 2 220 0
check 3 320 0
check 0 "" 2
check two "" 2
exit $status
