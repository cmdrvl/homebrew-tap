# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.1/verify-v0.10.1-aarch64-apple-darwin.tar.gz"
      sha256 "4fd3b56f9e4aef588473379b7faaea99d8f3166ee91e328847fe17209840b9e2"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.1/verify-v0.10.1-x86_64-apple-darwin.tar.gz"
      sha256 "a69085f52ba2e58772bf391397a72013644f34cf997f5d8fd9b46891b164b9fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.1/verify-v0.10.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "110079fefd6629043bf62f360c365e957eb331c5366f5b2a4f412fcabf2ebd43"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.1/verify-v0.10.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1f14851b95522861164e1c0d2ee0fe8e3a40950dc747a09eda01e524114ca2a"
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
