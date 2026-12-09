# typed: false
# frozen_string_literal: true

class Coverage < Formula
  desc "Population coverage and statistical adequacy of observed records"
  homepage "https://github.com/cmdrvl/coverage"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.4.0/coverage-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "936ebaaed95212ba94ae414d9e52c6d074ae6d64c4f0c787e2820254bac45b51"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.4.0/coverage-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "f087e621dcdfbbf288c1eb918f7a5f3a65c7784359df55d221ec2e268d322628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.4.0/coverage-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58147c77e9f9b34ccbf508bc615c06d0f702e2abed3d716472c8a3b0e9e71684"
    end
    on_intel do
      url "https://github.com/cmdrvl/coverage/releases/download/v0.4.0/coverage-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d3b5e23fdfeb857c7d53918905c2159b7faf28cdac2427258471e1000c51e9ba"
    end
  end

  def install
    bin.install "coverage"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/coverage --version")
  end
end
