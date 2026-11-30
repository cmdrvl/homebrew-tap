# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.0/verify-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "92e3b2633a10e6eae91c89f9e9c49e4a03d95b3a57167710e63cfcae672e1f70"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.0/verify-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "3787ceadecc6d3150a5d7b501b4c7def9c096ced40b91658c12eb34fff8cd4f3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.0/verify-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbeb79d2e62875ee8042768995de80b3ca6ed6d4cf13e53a529912339c24763d"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.0/verify-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbacf472aee57a56e6cabb61df1d7279c64b7a2faf09539776394c0e61a4340f"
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
