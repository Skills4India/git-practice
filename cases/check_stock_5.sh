#!/usr/bin/env bash
quantity=5
minimum=5

if [ "$quantity" -lt "$minimum" ]; then
  printf "low stock: quantity=%s minimum=%s\n" "$quantity" "$minimum"
  exit 1
fi

printf "stock ok: quantity=%s minimum=%s\n" "$quantity" "$minimum"
exit 0
