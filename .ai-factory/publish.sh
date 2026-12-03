#!/bin/sh
# Publish an AI agent adapter into the repository root.
# Usage: ./.ai-factory/publish.sh <agent>
set -eu

script_dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
root=$(dirname -- "$script_dir")
adapters="$script_dir/adapters"

usage() {
    echo "Usage: $0 <agent>" >&2
    echo "Available adapters: $(ls "$adapters" | tr '\n' ' ')" >&2
    exit 1
}

[ "$#" -eq 1 ] || usage
agent=$1

case "$agent" in
    '' | . | .. | */*) usage ;;
esac

[ -d "$adapters/$agent" ] || usage

cp -RL "$adapters/$agent/." "$root/"
echo "Published '$agent' adapter."
