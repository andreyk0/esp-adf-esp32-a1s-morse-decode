# Requires the ESP-IDF and ESP-ADF environments to be loaded (README, Build).

default: build

build:
    idf.py build

# Empties build/ but keeps it a btrfs subvolume, so fs snapshots skip build output; a build/ that
# is not a subvolume yet (a fresh clone, or a tool that deleted it) becomes one.
clean:
    #!/usr/bin/env bash
    set -euo pipefail
    # A btrfs subvolume root always has inode 256.
    if [[ -e build && "$(stat -c %i build)" == 256 ]]; then
        find build -mindepth 1 -delete
    else
        rm -rf build
        btrfs subvolume create build
    fi
