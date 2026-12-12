# typed: false
# frozen_string_literal: true

class Assess < Formula
  desc "Deterministic decision classification over a spine evidence bundle"
  homepage "https://github.com/cmdrvl/assess"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.1/assess-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "57dfddf1efa87c8e10be628040492ee78386aacf6d35dff29404ccb8aea6b2c3"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.1/assess-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "efa2cbf457214ee7791ea6b30f143eb001e4ba6f4d23287ea1811174097569af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.1/assess-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3530acb5cfc8687c596e3aba42b0fc3e966da0e807c4d02f7cc491e45dfdc6ab"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.6.1/assess-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0b2e55fffe5982950f7fc02a6243c5f4ee023404e2d53428fab706d6bced160"
    end
  end

  def install
    bin.install "assess"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/assess --version")
  end
end
