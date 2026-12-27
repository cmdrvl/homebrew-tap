# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.28.0/canon-v0.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "0022a93ece951470309a2e68788a8985d480eb5b882460e123198d670777bf26"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.28.0/canon-v0.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "8826329efd7d43b9a0a3bda329f7ef793ee1d97391c45d84dfab1f7bfbaa58b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.28.0/canon-v0.28.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d86eae835a120baa6b69c3b4e201a7f28e350f4385601e3235bd4526e3dcf443"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.28.0/canon-v0.28.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fa75f3ed6e2f1dac0c4930c796134fe9679842c2fb70cdc7fb1be15e52e2377"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
