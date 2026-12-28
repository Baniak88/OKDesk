#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "$0")" && pwd)"
rev=c3ba6f9b8e82266c839e86d104966ec568eb5f5f
dest="${1:-$root/rustdesk}"
if [[ -e "$dest" ]]; then echo "Choose an unused directory: $dest" >&2; exit 1; fi
git clone --no-checkout https://github.com/rustdesk/rustdesk.git "$dest"
git -C "$dest" checkout --detach "$rev"
git -C "$dest" submodule update --init --recursive
git -C "$dest" apply --check "$root/okdesk.patch"
git -C "$dest" apply "$root/okdesk.patch"
git -C "$dest" diff --check
echo "OKDesk source ready in $dest"
