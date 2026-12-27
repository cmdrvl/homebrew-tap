# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.2/canon-v0.29.2-aarch64-apple-darwin.tar.gz"
      sha256 "c7b2ecc7f3a49b797e21f800780b4a63d01bbadd2f8082a48c3abfca53b3a469"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.2/canon-v0.29.2-x86_64-apple-darwin.tar.gz"
      sha256 "e218750eec442ba37d09b257ddce58753ff8a3264c9d2873c1f3a154217a616e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.2/canon-v0.29.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e79db7cd5a81dc6a58522755609117dab39aa50f29e603ce2dad74c28e0ed3fb"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.2/canon-v0.29.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ec51f6154b4aed19abd3fbfd0630791e54e021fe5848db15a4aa9c4dcdf9f713"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
