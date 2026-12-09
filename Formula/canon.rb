# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.1/canon-v0.20.1-aarch64-apple-darwin.tar.gz"
      sha256 "711f83989dac7bccb9efb02c316339c15b9def0e2b06b51b88896c5b959961a8"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.1/canon-v0.20.1-x86_64-apple-darwin.tar.gz"
      sha256 "94df87c5d411ef52d24d7938494ecafe7826f16a20a138dbad60e77f40c30625"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.1/canon-v0.20.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3b2acd88391e80a7ae51a267565501a176671679cc0ee44c1ca65aff318e20a5"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.20.1/canon-v0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab6f63160ac536ef4956d04b889cf36d894ddf6d4877da950ace2dde18b418d4"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
