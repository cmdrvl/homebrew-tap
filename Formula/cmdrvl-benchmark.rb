# typed: false
# frozen_string_literal: true

class CmdrvlBenchmark < Formula
  desc "Gold-set scoring for extraction pipelines"
  homepage "https://github.com/cmdrvl/benchmark"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.6.0/benchmark-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "551465edb72aabf6d0fde4d1d6ce02c5ed2840c1999518c7a1a0f17113f19852"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.6.0/benchmark-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "e43e856717adb2fc8f30af71c21687eea371c7564faebb721e3a16fb570ca4a1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.6.0/benchmark-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "423f9bd27e0ab8d450da050aebdf69dd3c782cc215a2c93a0919439f6daf7eec"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.6.0/benchmark-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "25af5ebac102da17c5f5a22561e28a799cb79a3798c70fac202a9ca0210dba53"
    end
  end

  def install
    bin.install "benchmark"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/benchmark --version")
  end
end
