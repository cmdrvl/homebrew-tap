# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.0/canon-v0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "1ce54508272697ecb0568676ae0185fe6d56c66eab7de44f3ced5cca05eddeb4"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.0/canon-v0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "90fde8bcfcd5ee214488dde427a905cc42b651ed7896580c9406365f5225bea8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.0/canon-v0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85023bd514bd99fb81a700043ec4346086e397e9f5d7491f993e9a889e234f77"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.0/canon-v0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ec4dad00c0f0343cd51db6a6f31d9a102c1801341483f497a7fb56627f38af0"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
