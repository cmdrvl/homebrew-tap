# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.1/canon-v0.29.1-aarch64-apple-darwin.tar.gz"
      sha256 "60bb7db31e32a64c9043d98b0771fb67d450199209e88a41dbcdd99a0ea9650d"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.1/canon-v0.29.1-x86_64-apple-darwin.tar.gz"
      sha256 "c136acac32a95025aeb759df5fc10aa785c85a9294b42ad2a4e6fbf6260c053e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.1/canon-v0.29.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bd9e3209c790d465f41ef4ddb6df1b4dbf1123747a3e58dd81a99b97e11fddff"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.1/canon-v0.29.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94f4e3d31f3c187f40e2d4b41936c6b1bcea044ac129066c6f3fde5dc8e25bf7"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
