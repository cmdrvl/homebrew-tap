# typed: false
# frozen_string_literal: true

class Decoding < Formula
  desc "Deterministic convergence engine for legacy-system archaeology"
  homepage "https://github.com/cmdrvl/decoding"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.7.0/decoding-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "586eb93d7f89019a7c428f3de26486a1ffd6399e08e3fabfc770a26a76ba5769"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.7.0/decoding-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "6a571150e7ff842ed1736dad72a5850a13958baaa742a0e5bfb8ac03aebf9f1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.7.0/decoding-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7932f157ded5ab07cdece2b7defc11f2241965549ce9d7815cb52e7db4485b1e"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.7.0/decoding-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "66c9ffd059a15c9d02d14221968e1689f29af6c8dc579ce5ac89a7101b6185b3"
    end
  end

  def install
    bin.install "decoding"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decoding --version")
  end
end
