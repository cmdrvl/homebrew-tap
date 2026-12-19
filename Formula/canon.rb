# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.1/canon-v0.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "24cc7ea2a48a0762c06f87d1b46af0a6317e9991ab4d5bf6fdb1238ddf09a46b"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.1/canon-v0.26.1-x86_64-apple-darwin.tar.gz"
      sha256 "3cc2e69a566fd7110571e5782975e1c6224da815b70d75fceb813d334469b99a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.1/canon-v0.26.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9d3a0c78d4fee0432766ff4959ebf9b5726bae041f9cb649427b201ea8e2d836"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.26.1/canon-v0.26.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "626d1890e25728d75710ed9394d8e5ebb9de5d43c015754318a9e8bb065bcfa5"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
