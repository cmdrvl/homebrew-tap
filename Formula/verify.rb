# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.3/verify-v0.10.3-aarch64-apple-darwin.tar.gz"
      sha256 "de3205ff57c28f097570b49324fa0e85337a4a2aefa2278a370cba18709453c8"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.3/verify-v0.10.3-x86_64-apple-darwin.tar.gz"
      sha256 "3cd4a85c06db81507efbfa5a7b72dcb917a50b278909dc84af64b155174bad48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.3/verify-v0.10.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5e10e432370bfda8ff957ceb32f7feff945f5ba15ff1200f799ec4c82b540882"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.3/verify-v0.10.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa5246b9675ac3ca53346b6b9da27c8904f396c1c32044f83c2909328476b794"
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
