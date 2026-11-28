# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.18.0/canon-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "1a1b5779c678c82d91364f10d450031cc130aa7efa50da196486a94047aadd9a"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.18.0/canon-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "be123ba953fae9ccb05eb36091e48c2af4146a7a5ebef3510f4e745e8efdc40a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.18.0/canon-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9783405ec7e5967a6a218b1c058ae272f59e6ff8040d1103877b0df4e20cb7d0"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.18.0/canon-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e7336b6e34cabdeb2220da01dae6d03dc8137bdff58022db1eaec274d2b4fb99"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
