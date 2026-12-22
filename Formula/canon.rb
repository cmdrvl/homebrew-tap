# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.2/canon-v0.27.2-aarch64-apple-darwin.tar.gz"
      sha256 "e5c7a79236d125e8667f24d978a240cbee3d37fe1bb42823f03f55b53607ed4a"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.2/canon-v0.27.2-x86_64-apple-darwin.tar.gz"
      sha256 "74b9950762c9a38c5fd3600d153129ef66267fa1697c830473fba9d092c5f3ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.2/canon-v0.27.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "545e15412096379f7d21414769f430115f1084cfeafde28d26c9c3c2103b7031"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.2/canon-v0.27.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e1f0d8c37a9152bd7ea16c423cb41cc68b53d5d6aacf933015fe7cd52c6f92b"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
