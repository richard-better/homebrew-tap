#!/usr/bin/env bash
# Moves the Menagerie cask to the newest published release, and writes the cask the first
# time. Never goes back to an older version, even if newer releases were deleted.
set -euo pipefail

repository=richard-better/menagerie
cask=Casks/menagerie.rb
current="$(sed -n 's/^  version "\(.*\)"$/\1/p' "$cask" 2> /dev/null || true)"

# Releases are v1.2.3. Prints the newest, if it is newer than the cask's current version.
latest="$(gh api --paginate "repos/$repository/releases" \
  --jq '.[] | select((.draft | not) and (.prerelease | not)) | .tag_name' |
  python3 -c '
import re, sys
current = sys.argv[1]
key = lambda version: [int(part) for part in version.split(".")]
versions = [m.group(1) for m in (re.fullmatch(r"v(\d+\.\d+\.\d+)", line.strip()) for line in sys.stdin) if m]
if versions and (not current or key(max(versions, key=key)) > key(current)):
    print(max(versions, key=key))
' "$current")"
if [[ -z "$latest" ]]; then
  echo "menagerie is up to date${current:+ at $current}"
  exit 0
fi

temporary="$(mktemp -d)"
trap 'rm -rf "$temporary"' EXIT
gh release download "v$latest" --repo "$repository" --dir "$temporary" \
  --pattern SHA256SUMS --pattern "Menagerie-$latest.zip"
checksum="$(shasum -a 256 "$temporary/Menagerie-$latest.zip" | cut -d ' ' -f 1)"
[[ "$(cat "$temporary/SHA256SUMS")" == "$checksum  Menagerie-$latest.zip" ]] ||
  { echo "Menagerie-$latest.zip does not match SHA256SUMS" >&2; exit 1; }

mkdir -p Casks
cat > "$cask" <<CASK
cask "menagerie" do
  version "$latest"
  sha256 "$checksum"

  url "https://github.com/$repository/releases/download/v#{version}/Menagerie-#{version}.zip"
  name "Menagerie"
  desc "Menu bar manager for a fleet of Nix machines"
  homepage "https://github.com/$repository"

  depends_on arch: :arm64
  depends_on macos: ">= :golden_gate"

  app "Menagerie.app"

  zap trash: [
    "~/Library/Application Support/me.richardb.menagerie",
    "~/Library/Preferences/me.richardb.menagerie.plist",
  ]
end
CASK
ruby -c "$cask"
echo "menagerie is now at $latest"
