# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.23.0/canon-v0.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "4802ea2a1cda2b1a995f42d512c39701a76a60a06bc7963756c38827bdc0862b"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.23.0/canon-v0.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "71f176c798df2f6e253f2b413edd5fa6973b5fa95c90da175ee810f5b00d17ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.23.0/canon-v0.23.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0f4851541be557ee9128b444c3e7d0ff61ea8d86e9625b188bc31f8a029daaf"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.23.0/canon-v0.23.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ac0ac69db0a8888e229cf6ac3f171fa09759475785443e31955d5343b9817c5"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
