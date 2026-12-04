# typed: false
# frozen_string_literal: true

class Coverage < Formula
  desc "Population coverage and statistical adequacy of observed records"
  homepage "https://github.com/cmdrvl/coverage"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.2.0/coverage-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "4d9e6fce02c9daf84cbad0ea1c25bcb1dcbb8064d0731f7419f4040dcd7bf755"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.2.0/coverage-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "082e38baa00cb93ad14fafd13ed6afb648c49d74f934bc46830e67cc579ec74a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.2.0/coverage-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4325be76cb1012a7ed7951a0e2088e76dd4e6d5f25f030a079cda491526deef8"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.2.0/coverage-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5da733ccfdf65466edc49e0ca047cda4024192baf056a0e2e05bf9f881b283c"
    end
  end

  def install
    bin.install "coverage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coverage --version")
  end
end
