#!/bin/sh
set -eu

if [ "$(id -u)" -ne 0 ]; then
    echo "run me with sudo" >&2
    exit 1
fi

src="$(cd "$(dirname "$0")/../.system-root" && pwd)"

cd "$src"
find . -type f | while read -r f; do
    dest="/${f#./}"
    if ! cmp -s "$f" "$dest" 2>/dev/null; then
        install -Dm644 "$f" "$dest"
        echo "updated $dest"
    fi
done
