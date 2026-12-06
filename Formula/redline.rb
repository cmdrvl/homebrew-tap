# typed: false
# frozen_string_literal: true

class Redline < Formula
  desc "Diff two document versions and report every change as exact byte spans"
  homepage "https://github.com/cmdrvl/redline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.1/redline-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "85e9982871f5182a6b88d7d4d13f67851e7140c2b798f813db0947fa3e948b44"
    end
    on_intel do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.1/redline-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "96f2e742c74f95c5025570cebf3f1cab509988441195deca454294bd460addcb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.1/redline-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "afbe36d049b1a2bfd2fcc0fce82255e788b2cce90e321a498ff6db18e93c4f20"
    end
    on_intel do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.1/redline-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86b800fe09ee76e4ca614a5c727d16178d040238a82cd2dd68701b0ba26c8677"
    end
  end

  def install
    bin.install "redline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/redline --version")
  end
end
