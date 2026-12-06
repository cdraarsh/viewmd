#!/bin/bash
set -euo pipefail

version=11.17.2
archive_sha512=57a2b70bc101744b0f1595d228c25eea9a50384371b87011afd1af1d7e21878ee501b84c443f6a7f8a042bb2e869143150b31af34feab798073bbdda0a578106
runtime_sha256=581ed7d74bd9048d0e3a91363927d72ef22942d7722546b27f7cc29e35390eb8
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
runtime="$script_dir/../Sources/ViewMD/Resources/mermaid.min.js"

if [[ -f "$runtime" ]] && printf '%s  %s\n' "$runtime_sha256" "$runtime" | shasum -a 256 -c -s; then
    exit 0
fi

workspace="$(mktemp -d)"
trap 'rm -rf "$workspace"' EXIT
archive="$workspace/mermaid.tgz"
curl --proto '=https' --proto-redir '=https' --fail --silent --show-error --location \
    --retry 2 --max-time 45 --output "$archive" \
    "https://registry.npmjs.org/mermaid/-/mermaid-$version.tgz"
printf '%s  %s\n' "$archive_sha512" "$archive" | shasum -a 512 -c -s
tar -xOf "$archive" package/dist/mermaid.min.js > "$workspace/mermaid.min.js"
printf '%s  %s\n' "$runtime_sha256" "$workspace/mermaid.min.js" | shasum -a 256 -c -s
mv "$workspace/mermaid.min.js" "$runtime"
