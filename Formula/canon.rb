# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.25.0/canon-v0.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "f5c6ed06147d91c9292c86d691c116f8d6d7b6b8f1111d1cddcd484fa24bce57"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.25.0/canon-v0.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "35f2dd0327700c8b49a3f5f94edd0df073f9662662f52bbb4d02c9aedd7e4558"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.25.0/canon-v0.25.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4fd2be9896882715e759ee6572c1f58cba6558d316ff35d93f649e70979c1249"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.25.0/canon-v0.25.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "10d039eb1b2428f1a6a7e19a22c6135cb2966fdbe6567f7aa1967fcfb8cf71e0"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
