#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

bump() {
  local cask="$1" repo="$2" asset="$3"
  local file="Casks/$cask.rb"
  local tag version current name sha tmp

  tag="$(gh api "repos/$repo/releases/latest" --jq .tag_name)"
  version="${tag#v}"
  current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$file")"

  if [[ "$version" == "$current" ]]; then
    echo "$cask: $current is the latest"
    return
  fi

  name="${asset//\{version\}/$version}"
  tmp="$(mktemp -d)"
  gh release download "$tag" --repo "$repo" --pattern "$name" --dir "$tmp"
  sha="$(shasum -a 256 "$tmp/$name" | cut -d' ' -f1)"
  rm -rf "$tmp"

  sed -i.bak \
    -e "s/^  version \".*\"$/  version \"$version\"/" \
    -e "s/^  sha256 \".*\"$/  sha256 \"$sha\"/" \
    "$file"
  rm -f "$file.bak"
  echo "$cask: $current -> $version"
}

bump awesomeb francescarpi/awesomeb "AwesomeB-{version}-arm64.dmg"
bump aftersight francescarpi/aftersight "AfterSight-{version}-macos-arm64.zip"
