# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.17.0/canon-v0.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "6aa549e4fa21e501a3e06a302985aea065b9b532f6a0f0d5a07b9c3e04fc540f"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.17.0/canon-v0.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "9436eff844bf201de487b1f3299845de85763de6a91e3c246b8f05de3de21f43"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.17.0/canon-v0.17.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cfebb9a2aea442c723f9b5a615bfeb48abe835576fcd93a19e2b02bb5784273c"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.17.0/canon-v0.17.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4356d9ef8abbe8bd9b1cfe2c52df689b96d40108579dbc9b021c08d7cd29345"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
