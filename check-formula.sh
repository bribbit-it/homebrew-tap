#!/bin/bash
# Compares Formula/conduiter.rb with the release's own list of checksums, whose signature is checked first:
#
#   ./check-formula.sh [<folder with SHA256SUMS-<version> and SHA256SUMS-<version>.sig>]
#
# Without a folder the two files are fetched from conduiter.com.
set -euo pipefail
cd "$(dirname "$0")"
version=$(sed -nE 's/^  version "([0-9]+\.[0-9]+\.[0-9]+)"$/\1/p' Formula/conduiter.rb)
[ -n "$version" ] || { echo "the formula has no version" >&2; exit 1; }
list=SHA256SUMS-$version
if [ $# -gt 0 ]; then
  from=$1
else
  from=$(mktemp -d)
  trap 'rm -rf "$from"' EXIT
  for name in "$list" "$list.sig"; do
    curl --proto '=https' --fail --silent --show-error --output "$from/$name" "https://conduiter.com/download/cli/$name"
  done
fi
ssh-keygen -Y verify -f allowed_signers -I release@conduiter.com -n conduiter-release -s "$from/$list.sig" <"$from/$list"
# Each archive the formula names, with the checksum in the line under it, in the form of the list.
named=$(VERSION="$version" perl -0ne 'while (m{/(conduiter-#\{version\}-[a-z0-9_-]+\.tar\.gz)"\s+sha256 "([0-9a-f]{64})"}g) { my ($n, $s) = ($1, $2); $n =~ s/#\{version\}/$ENV{VERSION}/; print "$s  $n\n" }' Formula/conduiter.rb | LC_ALL=C sort)
[ "$(grep -c 'url "' Formula/conduiter.rb)" = "$(wc -l <<<"$named" | tr -d ' ')" ] || { echo "the formula has an address without a checksum" >&2; exit 1; }
[ "$named" = "$(LC_ALL=C sort "$from/$list")" ] || { echo "the formula and the signed list of version $version differ" >&2; exit 1; }
echo "the formula is the signed release $version"
