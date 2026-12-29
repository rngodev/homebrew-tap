#!/bin/bash
# Updates Formula/cli.rb to an rngo release: the given version, or the latest one.
#
#   ./update_formula.sh           # latest release
#   ./update_formula.sh 0.44.0    # a specific release
#
# rngo's release workflow runs this with the new version, then commits and pushes the
# result. Set GITHUB_TOKEN to authenticate the GitHub API calls.

set -euo pipefail

REPO="rngodev/rngo"
FORMULA_FILE="Formula/cli.rb"

if [ $# -gt 0 ]; then
  RELEASE_URL="https://api.github.com/repos/${REPO}/releases/tags/$1"
else
  RELEASE_URL="https://api.github.com/repos/${REPO}/releases/latest"
fi

AUTH=()
if [ -n "${GITHUB_TOKEN:-}" ]; then
  AUTH=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
fi

echo "Fetching ${RELEASE_URL}..."
if ! RELEASE_DATA=$(curl -fsSL "${AUTH[@]+"${AUTH[@]}"}" "$RELEASE_URL"); then
  echo "Error: couldn't fetch the release from ${RELEASE_URL}"
  exit 1
fi

VERSION=$(echo "$RELEASE_DATA" | jq -r '.tag_name')
echo "Version: $VERSION"

# SHA256 of a target's zip, from the digest GitHub records for the release asset.
sha_for() {
  local asset="rngo-${VERSION}-$1.zip"
  local digest
  digest=$(echo "$RELEASE_DATA" | jq -r --arg name "$asset" '.assets[] | select(.name == $name) | .digest')
  if [ -z "$digest" ] || [ "$digest" == "null" ]; then
    echo "Error: release $VERSION has no asset $asset, or GitHub has no digest for it" >&2
    return 1
  fi
  echo "${digest#sha256:}"
}

DARWIN_INTEL_SHA=$(sha_for x86_64-apple-darwin)
DARWIN_ARM_SHA=$(sha_for aarch64-apple-darwin)
LINUX_INTEL_SHA=$(sha_for x86_64-unknown-linux-musl)
echo "  x86_64-apple-darwin: $DARWIN_INTEL_SHA"
echo "  aarch64-apple-darwin: $DARWIN_ARM_SHA"
echo "  x86_64-unknown-linux-musl: $LINUX_INTEL_SHA"

echo "Updating $FORMULA_FILE..."

cat > "$FORMULA_FILE" << EOF
class Cli < Formula
  desc 'The CLI for the rngo data simulation API'
  homepage 'https://rngo.dev/docs/cli'
  version '${VERSION}'

  if OS.mac? && Hardware::CPU.intel?
    url 'https://github.com/${REPO}/releases/download/${VERSION}/rngo-${VERSION}-x86_64-apple-darwin.zip'
    sha256 '${DARWIN_INTEL_SHA}'
  end

  if OS.mac? && Hardware::CPU.arm?
    url 'https://github.com/${REPO}/releases/download/${VERSION}/rngo-${VERSION}-aarch64-apple-darwin.zip'
    sha256 '${DARWIN_ARM_SHA}'
  end

  if OS.linux? && Hardware::CPU.intel?
    url 'https://github.com/${REPO}/releases/download/${VERSION}/rngo-${VERSION}-x86_64-unknown-linux-musl.zip'
    sha256 '${LINUX_INTEL_SHA}'
  end

  def install
    bin.install 'rngo'
  end

  test do
    system "#{bin}/rngo"
  end
end
EOF

echo "✓ Formula updated to version $VERSION"
