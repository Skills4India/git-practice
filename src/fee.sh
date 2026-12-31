#!/usr/bin/env bash
seats=${1:-}
case $seats in
  [1-9]) ;;
  *) echo "Enter seats from 1 to 9" >&2; exit 2 ;;
esac
echo $(( seats * (100 + 20) ))
