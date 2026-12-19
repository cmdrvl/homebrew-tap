# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.0/canon-v0.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "567d07a91e7f8865e4b5c60c0b418bc44bf45bb5d97590a8ce67d91f8bbd2f6f"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.0/canon-v0.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "167025efd3956c3e940620070568b50a0c30bf869d6816fc2ea39da5f6190192"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.0/canon-v0.26.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2d82dd7559bc78781b90103f05a15669fb512f553eecc0b4957c2ac5231a9d5"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.0/canon-v0.26.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6cdfc998762ebc2d2d7dc2d19ec27fe244b3a20f14c4f748e2c5958dd295551"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
