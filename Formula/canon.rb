# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.22.0/canon-v0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "957c46311b80382b7db05083071b205cf8e35966ca7b61ddb40619f8da29d61d"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.22.0/canon-v0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "57f372b774122717f9b0924e467d2dd157d4a9314c618387db3b862ce442aa1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.22.0/canon-v0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6912b78d4c5b5fadcd3d6d41cd59d5aa49397ab8eb7523e992513547568320ba"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.22.0/canon-v0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97e4e05469e5e74dc2d284bad0c9b246e0bc0bc9ff6ab60e21628765f83fdbcb"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
