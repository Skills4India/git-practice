#!/usr/bin/env bash
bash --version | head -1; git --version; uname -s
run() { printf -- '--- %s\n' "$1"; bash "$1"; status=$?; echo "exit status: $status"; }
run starter/scripts/check_discount.sh
run worked/scripts/check_discount.sh
run practice/scripts/check_discount.sh
sed -i 's/^expected=80$/expected=79/' practice/scripts/check_discount.sh
run practice/scripts/check_discount.sh
for f in cases/*.sh; do run "$f"; done
sha256sum starter/scripts/check_discount.sh worked/scripts/check_discount.sh
