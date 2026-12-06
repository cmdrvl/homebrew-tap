# typed: false
# frozen_string_literal: true

class Coverage < Formula
  desc "Population coverage and statistical adequacy of observed records"
  homepage "https://github.com/cmdrvl/coverage"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.3.0/coverage-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "36c34920d3def94881727ecacd7676d3a1d9791f80cc4a50be90c77329f55a4e"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.3.0/coverage-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "fdc30abc4c051528f47e1d79de415aee0bb75fbc0dd0f87346abde407d560177"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.3.0/coverage-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7216ae9307de988cd45bbada23e3ff67eb48a7d0fe103056d2e3492caee539f6"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.3.0/coverage-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb5ea672488598aca470e440bb10d09e116a4795aa8239378260ea3a3ab5f0ec"
    end
  end

  def install
    bin.install "coverage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coverage --version")
  end
end
