#!/usr/bin/env bash
check() {
  got=$(bash eligibility.sh "$1")
  [ "$got" = "$2" ] || { echo "FAIL $1"; exit 1; }
  echo "ok $1"
}
check 20 "not eligible"
check 22 "eligible"
