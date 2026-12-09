# typed: false
# frozen_string_literal: true

class Lock < Formula
  desc "Create self-hashed dataset lockfiles"
  homepage "https://github.com/cmdrvl/lock"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/lock/releases/download/v0.8.0/lock-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "8794703907947f5000ddb76ba1908c8310b18260cde4fc04e201cf29890eb502"
    else
      url "https://github.com/cmdrvl/lock/releases/download/v0.8.0/lock-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "7cb34430fde6b563fe61365de0bc9f1c8213abb0eebe20776852fe396579698d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/lock/releases/download/v0.8.0/lock-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae90338570113cb7dec7cadc5f3d2e254e9146e6be82b915b9ed60527eeb9c65"
    else
      url "https://github.com/cmdrvl/lock/releases/download/v0.8.0/lock-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6da7b0b4be5712f2f1b59152ad60661256353395f5c0ad4d2f707ee39488231"
    end
  end

  def install
    bin.install "lock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lock --version")
  end
end
