# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.6/verify-v0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "41f8209234344cac211345adde0bf14bea749de38c61e2e1463dccc284671cbd"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.6/verify-v0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "3696bb6a27415dd1511104e19b16ef729cd5486670fd98c97658c332333e1a37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.6/verify-v0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41ec698cab4feb2a15a0beb4a1dff9efc89d605fe427c38871bca3010e460595"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.6/verify-v0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "72a8441459d4f2f4dee7ef2424e0a71347d676ca5bd14d64bb156ded6f2174e7"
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
