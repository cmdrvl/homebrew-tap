# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.21.0/canon-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "a318b3bab141eedb2ea405bf094597753e96f60e61be0fde9b571e8304bce575"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.21.0/canon-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "29b39167d44f256d42b4da0f2fafdb6961c255437b9d45732891e6d7ae3bba52"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.21.0/canon-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4786ac6df75633e9db9c07bc372bf8c228b3c9f8510b93f245103e8fba04bfe3"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.21.0/canon-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f96fcf5c01c8fc7a5ccc882d358aca49754b487732d67fa6f2df9844091c8d6d"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
