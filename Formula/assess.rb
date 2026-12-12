# typed: false
# frozen_string_literal: true

class Assess < Formula
  desc "Deterministic decision classification over a spine evidence bundle"
  homepage "https://github.com/cmdrvl/assess"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.0/assess-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "7bfd4877c13f063227d6dde15dd967f69e0dc3bc4ee384224e12343792b03aca"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.0/assess-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "34aa2a80c59e8f0d369e8928a2aabef14d733a54e249bda2bbd5e0f8d40f67dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.0/assess-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b66a8433fe65a495803484160028303da351f544748732892f77dbc83549b5c"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.0/assess-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "52abb95e44843e8e49d3c3c604a5ed70e282aa28bad290db00a90295bb4803d2"
    end
  end

  def install
    bin.install "assess"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/assess --version")
  end
end
