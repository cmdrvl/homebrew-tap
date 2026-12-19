# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.24.0/canon-v0.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "9dce4605c4c3eae7b358db853bac9c375f366dd9f37cf965a22be166c451aed3"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.24.0/canon-v0.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "6eafdd941a309aadf5ff2a4a21a705643628a24d8a98785aad8abf5513de7abf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.24.0/canon-v0.24.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5764671ef2e82488fffb4b4644c18814aabffd11e255efe3ddc0da58da4b67c1"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.24.0/canon-v0.24.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "20bb293cee832163f7a13b0fc508011d0dd3d7c552dacdc1bf8ba07f9ff96ca0"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
