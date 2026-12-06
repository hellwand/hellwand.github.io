#!/usr/bin/env bash
# Writes the latest release of each listed repository into the release list of the page:
# the text of every <span class="ver" data-repo="NAME">...</span> becomes "TAG · DATE".
# A repository without a release keeps the committed text ("releases"), so the page still links
# to its releases. Needs gh with a token that can read the public repositories (GH_TOKEN).
# Usage: scripts/stamp-releases.sh <page.html>
set -euo pipefail
page=$1
repos=$(grep -o 'data-repo="[a-z0-9-]*"' "$page" | cut -d'"' -f2 | sort -u)
test -n "$repos"
for repo in $repos; do
  if ! line=$(gh release view -R "hellwand/$repo" --json tagName,publishedAt \
    --jq '"\(.tagName) \(.publishedAt)"' 2>/dev/null); then
    echo "$repo: no release, keeping the link text"
    continue
  fi
  read -r tag published <<<"$line"
  date=${published%%T*}
  [[ $tag =~ ^v?[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.]+)?$ ]] || { echo "$repo: unexpected tag $tag" >&2; exit 1; }
  [[ $date =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]] || { echo "$repo: unexpected date $date" >&2; exit 1; }
  ver=${tag#v}
  sed -i "s|data-repo=\"$repo\">[^<]*<|data-repo=\"$repo\">$ver · $date<|" "$page"
  grep -qF "data-repo=\"$repo\">$ver · $date<" "$page"
  echo "$repo: $ver ($date)"
done
