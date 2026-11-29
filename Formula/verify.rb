# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.8.0/verify-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "f5393ef0de7dd0b011f1051029a1ad57931972362e905d227abc3be6c0f9838e"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.8.0/verify-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5ccf0f1fa17941edfa74c30b1c916ab0b16b7fe12eda9578986a189c248a3c1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.8.0/verify-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a47f61658c8889301a0a9cadad24657f3ea20b7c25fb2ea7025b4c17d714e0e3"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.8.0/verify-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a94b53f6e303550cfa643f4924cdebc986f9fabf3a28ae6680b0a2be14b1c04"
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
