# typed: false
# frozen_string_literal: true

class Redline < Formula
  desc "Diff two document versions and report every change as exact byte spans"
  homepage "https://github.com/cmdrvl/redline"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.2/redline-v0.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "d252aa33215341759940c9b0586a5df4257cb05243acfa91fdf8f605bf1f2f3c"
    end
    on_intel do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.2/redline-v0.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "d199b692d4d6dc50df216e5867c49fad373d6139e49d9c9332fd8633980766ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.2/redline-v0.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62b0f04625b8cfbc519bb5de909c8cbf3e786b6b7ce3453dedd94fab9cd925c0"
    end
    on_intel do
      url "https://github.com/cmdrvl/redline/releases/download/v0.1.2/redline-v0.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "987bc239cdfc21f9107d36751760a6cf37e5431d0e4bf1793b1a2945205ad9b1"
    end
  end

  def install
    bin.install "redline"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/redline --version")
  end
end
