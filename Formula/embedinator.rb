# typed: false
# frozen_string_literal: true

# ============================================================================
# IMPORTANT: This formula is AUTO-UPDATED by GoReleaser on each CLI release.
# Do not edit manually -- your changes will be overwritten.
#
# GoReleaser replaces the following fields automatically:
#   - url (per-OS/arch download URL)
#   - sha256 (checksum for each archive)
#   - version
#
# See: https://goreleaser.com/customization/homebrew/
# ============================================================================

class Embedinator < Formula
  desc "TUI installer and manager for The Embedinator RAG system"
  homepage "https://github.com/Bruno-Ghiberto/The-Embedinator"
  license "Apache-2.0"

  # --- GoReleaser replaces everything below this line per platform ---

  on_macos do
    on_arm do
      url "https://github.com/Bruno-Ghiberto/The-Embedinator/releases/download/cli%2Fv0.0.0/embedinator_v0.0.0_darwin_arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_DARWIN_ARM64"
    end

    on_intel do
      url "https://github.com/Bruno-Ghiberto/The-Embedinator/releases/download/cli%2Fv0.0.0/embedinator_v0.0.0_darwin_amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_DARWIN_AMD64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Bruno-Ghiberto/The-Embedinator/releases/download/cli%2Fv0.0.0/embedinator_v0.0.0_linux_arm64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_ARM64"
    end

    on_intel do
      url "https://github.com/Bruno-Ghiberto/The-Embedinator/releases/download/cli%2Fv0.0.0/embedinator_v0.0.0_linux_amd64.tar.gz"
      sha256 "PLACEHOLDER_SHA256_LINUX_AMD64"
    end
  end

  # --- GoReleaser replaces everything above this line per platform ---

  # No dependencies -- embedinator is a statically linked Go binary.

  def install
    bin.install "embedinator"
  end

  test do
    assert_match "embedinator", shell_output("#{bin}/embedinator version")
  end
end
