# typed: false
# frozen_string_literal: true

class Coverage < Formula
  desc "Population coverage and statistical adequacy of observed records"
  homepage "https://github.com/cmdrvl/coverage"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.5.0/coverage-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "883d836999aa0284532517d3b9410a70016509e5a1f176efd05156670fbb1898"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.5.0/coverage-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "24ae91a19f1c15176649b4666f92497d2eb59fcb8db132841e86fb6785c22dd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.5.0/coverage-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e1e0cf6791efca9a98f00ea7aab86d6b7cc191b955d88a1b476c0d7c71f19b1"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.5.0/coverage-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c853b17d813ba196b89c720fadf1985dfcf35398b8e4d4de152da7914eec2e05"
    end
  end

  def install
    bin.install "coverage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coverage --version")
  end
end
