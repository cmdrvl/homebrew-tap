# typed: false
# frozen_string_literal: true

class Rvl < Formula
  desc "Reveal the smallest set of numeric changes that explain what actually changed"
  homepage "https://github.com/cmdrvl/rvl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.13.0/rvl-v0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "5bc64b86759d714611c05d5542752f8b3ebef538508d6908aee7ebc5eec33af4"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.13.0/rvl-v0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "fe9ad7918046a3f959dffe25f23bfa12e9c49d7c8a6290feea41695978e99b11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.13.0/rvl-v0.13.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d2ba80b48f6de73981ef4b1856a28b2724cae82d96606b16c45c3801adb68b4"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.13.0/rvl-v0.13.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9dc961a99972fce7a19199a49eea2de454423ccd9a65b09bbbc82d98a10442c"
    end
  end

  def install
    bin.install "rvl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rvl --version")
  end
end
