# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.0/canon-v0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "8d51b8ef0688347c76e73a7a432824fb3126252ecc131617688709fe7fcc4681"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.0/canon-v0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "11672629c355a095e52f28e0d7be22a3a9d65bc75824bedb284e57191ac1575e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.0/canon-v0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4d85bf40ad119d146a771e97ec5bc3b94d94918c6e5736aa4daec1c9eb89076"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.29.0/canon-v0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "430ebb0d1b9264ca9b699f134af2f7727e891da7aa10bf6830cfcd094075420f"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
