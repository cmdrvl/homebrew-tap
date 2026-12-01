# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.2/verify-v0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "3b1e7916e2d090f60988c8341e364ad4772589b0338f3d63057c0b1c8727976d"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.2/verify-v0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "d4d81dcd09ccb508d5477e53bc298814d34605adf58dd84b7c1192eeceb11340"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.2/verify-v0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ffdea7849f7a016d9b738fbed6be0e65a9e862cde4fea113acf168fafc97cfc0"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.2/verify-v0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fdc98d8e3138999b0a1553b555ba001ea2df7d0f986c50198eb5339d590e7e0b"
    end
  end

  def install
    bin.install "verify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verify --version")
    assert_match "verify doctor health: healthy", shell_output("#{bin}/verify doctor health")
  end
end
