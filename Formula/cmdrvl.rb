# typed: false
# frozen_string_literal: true

class Cmdrvl < Formula
  desc "One CLI for deterministic CMD+RVL data workflows"
  homepage "https://github.com/cmdrvl/cmdrvl"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.2.0/cmdrvl-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "8726292b20a7dbe2088d4075016b2b3ea054e99cbe4ab7df2ea59c92b3636a9b"
    end
    on_intel do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.2.0/cmdrvl-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "a8057eae24e8597d22898ce093c0d523a7a7cf4cbcf7770ebb38f3c3cc451188"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.2.0/cmdrvl-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c1aac6c4ab9e24081625629e73798da533f54e3938024a7f8ffaf5f837abe9fe"
    end
    on_intel do
      url "https://github.com/cmdrvl/cmdrvl/releases/download/v0.2.0/cmdrvl-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9a3a8b18e27ae5472c6d5342f3b3e45ba901c50c8c7ca476bb9be5d05305377"
    end
  end

  depends_on "cmdrvl/tap/chart"
  depends_on "cmdrvl/tap/coverage"
  depends_on "cmdrvl/tap/lock"
  depends_on "cmdrvl/tap/profile"
  depends_on "cmdrvl/tap/redline"
  depends_on "cmdrvl/tap/rvl"
  depends_on "cmdrvl/tap/shape"
  depends_on "cmdrvl/tap/verify"

  def install
    bin.install "cmdrvl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cmdrvl --version")
    assert_match "operator.v1", shell_output("#{bin}/cmdrvl capabilities --json")
  end
end
