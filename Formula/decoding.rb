# typed: false
# frozen_string_literal: true

class Decoding < Formula
  desc "Deterministic convergence engine for legacy-system archaeology"
  homepage "https://github.com/cmdrvl/decoding"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.6.0/decoding-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e25a9360b0df52d93d27aee2c541acc09bfdac96079c7b9e0e99b29a5e54fd90"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.6.0/decoding-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "b1d8fe04540800b36b92843bc11e65bbd6bae4330a6f9c9a36e2cb13b8fdc8a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.6.0/decoding-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e8808e7555ab48a3a09d087330f6ba430eaf4898f74900b092b743880e51106"
    end
    on_intel do
      url "https://github.com/cmdrvl/decoding/releases/download/v0.6.0/decoding-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "48dbc79dd53fd7cadf8e479216ce074383c9bfcc0b377ff223f29d99904f6c44"
    end
  end

  def install
    bin.install "decoding"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/decoding --version")
  end
end
