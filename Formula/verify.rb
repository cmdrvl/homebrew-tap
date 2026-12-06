# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.4/verify-v0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "164cf892fe5179a94f11a49db71f8863c0aadee0ef71c6955e999231aedac81b"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.4/verify-v0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "9bd4f6a8bafeb2bce0a2d7aed1b2b5dcb86d2f26c5fd05c42489f9777c2766bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.4/verify-v0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "45a197db7d605661cd489d8ffc69570c967e1a488277e6777f4674ca40404014"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.4/verify-v0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c468389bd19463a748d7642bb0d47a4d13c3c1613ee9d3e94369ea4784bb5a5"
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
