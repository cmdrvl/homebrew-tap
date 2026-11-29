# typed: false
# frozen_string_literal: true

class CmdrvlBenchmark < Formula
  desc "Gold-set scoring for extraction pipelines"
  homepage "https://github.com/cmdrvl/benchmark"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.1/benchmark-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "f5721d35015c0cf5966648b5ced613b21a83bb0029a196274948c5dc524171ce"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.1/benchmark-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "4ace4cded29b5247876f079ef40be5bd292e83d746a4bf30789ad3a41918ed81"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.1/benchmark-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef1239366a19f45b6de4a5a4f380aeb05fb5526b3f95db3a0789a1b04ca70a72"
    end
    on_intel do
      url "https://github.com/cmdrvl/benchmark/releases/download/v0.5.1/benchmark-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83059a40ce0ddaf2616f91fc22e682d984050194b02188b00cfdf73f19d7ec87"
    end
  end

  def install
    bin.install "benchmark"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/benchmark --version")
  end
end
