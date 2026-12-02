# typed: false
# frozen_string_literal: true

class Coverage < Formula
  desc "Population coverage and statistical adequacy of observed records"
  homepage "https://github.com/cmdrvl/coverage"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.1.0/coverage-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c22d1b2602b95bb3e69e0863ab7fe9a4e4636bcf544128321e66ec01d6be3c3f"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.1.0/coverage-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ef9b072d0be2fa09e6bb9cb034d596df26cf1e3b85237afedc473e73b5c0bc20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.1.0/coverage-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6575eba2c426142d8e24d6fd85c64059033a71ef979ddb1ed017258c415070f5"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.1.0/coverage-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99cf71e095cdc8c884852919c545815502f4e84383bfcd08ed42e45dfc4bb4f5"
    end
  end

  def install
    bin.install "coverage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coverage --version")
  end
end
