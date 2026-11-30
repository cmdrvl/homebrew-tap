# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.1/verify-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "15be6647ad4b5d2c6704b4ab114d0b4381d1860bb289fec77398a9cd80873ace"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.1/verify-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "0413542bac4faaa2cd58d3d3f4247f84bae4a1247f5f945212070723e2adfb46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.1/verify-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e956801d1e6151a559fc9920334339bc39e4f74e57cded575397259af82556f1"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.1/verify-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c63f429332e854c16031bdb715c76e328aefc030369be2cf99f2405a363d022"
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
