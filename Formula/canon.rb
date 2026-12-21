# typed: false
# frozen_string_literal: true

class Canon < Formula
  desc "Resolve messy identifiers to canonical IDs using versioned registries"
  homepage "https://github.com/cmdrvl/canon"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.1/canon-v0.27.1-aarch64-apple-darwin.tar.gz"
      sha256 "757780c7e6fca6c4c3f75cee633b330002f9df887ef63ee7fee5d00f842f81af"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.1/canon-v0.27.1-x86_64-apple-darwin.tar.gz"
      sha256 "45f3cefa6810bb554ca7b7953059a2aa306b30c03efed1ce1a18543940271ea8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.1/canon-v0.27.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08d164be8cff7bc04f1341ca5797b059268edc7ae1ac3575c435525899f14a3b"
    end
    on_intel do
      url "https://github.com/cmdrvl/canon/releases/download/v0.27.1/canon-v0.27.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2a06d7cd5c75032c63c80ff6c4557cb7ca94591dab3d6a0b6b5885700c7149b"
    end
  end

  def install
    bin.install "canon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/canon --version")
  end
end
