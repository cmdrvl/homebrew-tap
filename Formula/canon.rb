# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.0/canon-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "19ab244278f6b1196936dc54feae70b38a12ae558fda32ac7dac89b905bd7ec6"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.0/canon-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "43667a73ef53ecbf2044197c83cb3740bbc7902291f46e0f244d6abf807f9fba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.0/canon-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c4bcac6fcb68766a470103991a518bbdf65596c6cf23bd6f1e6916de653a350d"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.0/canon-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b318456f8d003a5688efe8e28c920bc4bc155270b1ee84d593b4710c3daff710"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
