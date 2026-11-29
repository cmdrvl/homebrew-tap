# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.19.0/canon-v0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "ec6877f37c505544665ffe731610432d6bb8a7eb0c494a46a8989eecccf8d078"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.19.0/canon-v0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "db3cc95bb6f6aa57654cd74909b1407483f7ba8c21386590e23b9bc323a6df1b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.19.0/canon-v0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a26287cd4b0dc7f7bf380c4a06027b1afd4506b35b2c918ab7afb17138569bb"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.19.0/canon-v0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89b94b9d6f39157d65f56e548980de33e3f666e62679f3a799f66db2a9670b10"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
