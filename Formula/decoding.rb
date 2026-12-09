# typed: false
# frozen_string_literal: true

class Decoding < Formula
  desc "Deterministic convergence engine for legacy-system archaeology"
  homepage "https://github.com/cmdrvl/decoding"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.8.0/decoding-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "27386d7d0ffed08cb8135c74d9fa0459cfe9b41d8b15c0f7147f6cd8b8d1cfd2"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.8.0/decoding-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "dc88fbcf6c564ec5253a71751c2804b6947a5825aee025f423ef5b6c2f262559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.8.0/decoding-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee13e77bf19af0675df56eaf38fef4e4fe22fc1cb80dc2a9a34bc446befb74af"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.8.0/decoding-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3caea09a9d711c32e25f406d8a2bcffe4cba39dd83c19c55a5faa36c270d7cf0"
    end
  end

  def install
    bin.install "decoding"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decoding --version")
  end
end
