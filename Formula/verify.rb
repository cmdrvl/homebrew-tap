# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.0/verify-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "bbd377964a7aeef2607f3e0c961c1b4a764ade4e6a742c04afba52e6e0776669"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.0/verify-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "13026a4151b53b5d1fd3b8a15132414ac60b343f8914a74d39b603a2c01b8de3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.0/verify-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ff20a385c5ee888b9ebdd87c3be4ebf6fc800489937b40f14858a9201390d17"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.0/verify-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f9fd50cad745ace47586a0920ca131ccff1cb31e06fb7b7d8775c2dc2ad0426"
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
