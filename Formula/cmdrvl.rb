# typed: false
# frozen_string_literal: true

class Cmdrvl < Formula
  desc "One CLI for deterministic CMD+RVL data workflows"
  homepage "https://github.com/cmdrvl/cmdrvl"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.1.0/cmdrvl-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "2546829b4c95920805b15952b90c38b46b1eafba12379bbee51388cc1ac7be30"
    end
    on_intel do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.1.0/cmdrvl-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "a55f45af08e07032f448d6fe2b2bf81fc5fba10485aec931ffe5e284ac18f1de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.1.0/cmdrvl-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5af5a3930d941de8b5a8cbe8c69ec4b47fdd901ce615bbedef709074c0ef7cc"
    end
    on_intel do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.1.0/cmdrvl-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "483c2e70f3984155c100bb4019da51bbd62f159eb990f6835a97cd4148eb7b94"
    end
  end

  depends_on "cmdrvl/tap/redline"
  depends_on "cmdrvl/tap/rvl"
  depends_on "cmdrvl/tap/shape"

  def install
    bin.install "cmdrvl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmdrvl --version")
    assert_match "operator.v1", shell_output("#{bin}/cmdrvl capabilities --json")
  end
end
