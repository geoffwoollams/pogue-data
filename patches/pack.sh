#!/bin/bash
# Pack each console's patches as Pogue downloads them: patches/<console>/ into patches/<console>.tar.gz. The same files always
# make the same archive. Its checksum goes into the console's own list of downloads, with the address of the commit that has it.
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
for d in */; do
    d=${d%/}
    # The licence and the notice go with the patches.
    cp -r "$d" "$tmp/"
    cp ../LICENSE ../NOTICE "$tmp/$d/"
    tar -C "$tmp" --sort=name --mtime=@0 --owner=0 --group=0 --numeric-owner --mode=u=rwX,go=rX --format=ustar -cf - "$d" | gzip -9n > "$d.tar.gz"
    sha256sum "$d.tar.gz"
done
