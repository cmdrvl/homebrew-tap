# typed: false
# frozen_string_literal: true

class Chart < Formula
  desc "Render grounded charts and verify their geometry and provenance"
  homepage "https://github.com/cmdrvl/chart"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.1/chart-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "1898ab9dc61a19ebed11360a5105f98da03a5696239f10d0e52a283347c1c383"
    end
    on_intel do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.1/chart-v0.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "f1ea39b27b39994381e03fc96c035a8884224507adbe0f1598953e7f396867c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.1/chart-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "41607750660698f9903dc6ee6ee76822f425b6c303b4067f2119399395ea92d0"
    end
    on_intel do
      url "https://github.com/cmdrvl/chart/releases/download/v0.1.1/chart-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2a7e52e7de6b957d226f7b8d5166d34c4a36c7962e9d1480d0d6dcce582ce50"
    end
  end

  def install
    bin.install "chart"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chart --version")
  end
end
