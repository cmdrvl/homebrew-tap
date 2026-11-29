# typed: false
# frozen_string_literal: true

class Shape < Formula
  desc "Structural comparability gate for CSV datasets"
  homepage "https://github.com/cmdrvl/shape"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/shape/releases/download/v0.12.0/shape-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "34798f576afb193a5dee2edcb5b133d023c33c2b0b747f83922c38a5453975d3"
    end
    on_intel do
      url "https://github.com/cmdrvl/shape/releases/download/v0.12.0/shape-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "7439ad5deec543d08d9b0401cbdd53ffa141148afc08c754943fca6789cd0d93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/shape/releases/download/v0.12.0/shape-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23c16fc96f693bb82ee5667af4509cb0b834faca879f8bb30e19a3496598e2e3"
    end
    on_intel do
      url "https://github.com/cmdrvl/shape/releases/download/v0.12.0/shape-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b33bc2557883cd399c28b9dfd918d3f372797f1cbb6cbc25c5db472060175de"
    end
  end

  def install
    bin.install "shape"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/shape --version")
  end
end
