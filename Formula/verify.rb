# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.5/verify-v0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "dbbb0d3635a41c06de5263cab4f3854c453d5195c2eb156c61c12a47a971d8c6"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.5/verify-v0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "a9026a5347e0353ba6e28b64c8363c7847690bbccec806d63379b44dd8cf4bb3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.5/verify-v0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f68838e8293533e5387f5a2aa7e6df340261fac128c9523921a0f89e71f834d"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.9.5/verify-v0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "766d0059952863acc309c13b6b6b0f2b7c9e9e8314bf10669350aba170f2766d"
    end
  end

  def install
    bin.install "verify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verify --version")
    assert_match "verify doctor health: healthy", shell_output("#{bin}/verify doctor health")
  end
end
