#!/bin/bash
# Script to manually update the Homebrew formula
# Usage: ./update-formula.sh <version> <x86_64_sha256> <aarch64_sha256>

set -e

if [ "$#" -ne 3 ]; then
    echo "Usage: $0 <version> <x86_64_sha256> <aarch64_sha256>"
    echo "Example: $0 0.1.0 abc123... def456..."
    exit 1
fi

VERSION="$1"
X86_64_SHA="$2"
AARCH64_SHA="$3"

# Update the formula
sed -i.bak "s/version \".*\"/version \"${VERSION}\"/" Formula/moth.rb
sed -i.bak "s|releases/download/v[0-9.]*/moth-[0-9.]*-x86_64|releases/download/v${VERSION}/moth-v${VERSION}-x86_64|g" Formula/moth.rb
sed -i.bak "s|releases/download/v[0-9.]*/moth-[0-9.]*-aarch64|releases/download/v${VERSION}/moth-v${VERSION}-aarch64|g" Formula/moth.rb
sed -i.bak "s/sha256 \".*\" # x86_64/sha256 \"${X86_64_SHA}\"/" Formula/moth.rb
sed -i.bak "s/sha256 \".*\" # aarch64/sha256 \"${AARCH64_SHA}\"/" Formula/moth.rb
sed -i.bak "s/PLACEHOLDER_X86_64_SHA256/${X86_64_SHA}/" Formula/moth.rb
sed -i.bak "s/PLACEHOLDER_ARM64_SHA256/${AARCH64_SHA}/" Formula/moth.rb
rm Formula/moth.rb.bak

echo "Formula updated to version ${VERSION}"
echo "Remember to commit and push the changes:"
echo "  git add Formula/moth.rb"
echo "  git commit -m 'Update moth to ${VERSION}'"
echo "  git push"
