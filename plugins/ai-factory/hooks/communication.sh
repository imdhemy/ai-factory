#!/bin/sh
set -eu
dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cat "$dir/communication.md"
printf '\n'
exit 0
