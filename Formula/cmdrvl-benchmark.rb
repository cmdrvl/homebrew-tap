# typed: false
# frozen_string_literal: true

class CmdrvlBenchmark < Formula
  desc "Gold-set scoring for extraction pipelines"
  homepage "https://github.com/cmdrvl/benchmark"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.0/benchmark-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "999e7cb59e136b1a9d25d36a84731b30b8e226aba9a81c7eadc0a0df06fb11a0"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.0/benchmark-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "312d0b5d1f98ec53d99ecd7157229d3b7b13e96198602b9d0a9485776e93ea7c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.0/benchmark-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90b4c8c61b70ce3772385687609b637d58a1aaf0d0a1064d19d7835eb5b0b88e"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.0/benchmark-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b23867d759f2d97d8f9e23b0f32539f2d5fa307e58a9a35bb6d144750e083e05"
    end
  end

  def install
    bin.install "benchmark"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/benchmark --version")
  end
end
