# typed: false
# frozen_string_literal: true

class Chart < Formula
  desc "Render grounded charts and verify their geometry and provenance"
  homepage "https://github.com/cmdrvl/chart"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.0/chart-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8c2abe17734e15c1ba3a0a76c10dea550e797557ebc08e61f75048cd15514adb"
    end
    on_intel do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.0/chart-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "e151da3532e8b2da41dd970a757937bca6664c595002a0a6be59f2d284f98184"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.0/chart-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "125f79593371ce9ac268f2d1cf1ba0f63e63a295c7458895822b1ab7a2499194"
    end
    on_intel do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.0/chart-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11da05621fa8118b9842601f90693117a69e0be33d8d90ffa93b8b5f8cf33061"
    end
  end

  def install
    bin.install "chart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chart --version")
  end
end
