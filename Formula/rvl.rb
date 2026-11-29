# typed: false
# frozen_string_literal: true

class Rvl < Formula
  desc "Reveal the smallest set of numeric changes that explain what actually changed"
  homepage "https://github.com/cmdrvl/rvl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.11.0/rvl-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "5f1dfa55ca40f350e75efe90d3fcfb9a6637f0427f8d2ec22858b85e2fab58b0"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.11.0/rvl-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "a3281c2e8c5f1664d8671bb5f6c29f51643b66ba2b382096060408a75e88ac11"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.11.0/rvl-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c341a8148deb121744c208e1fb799246db78fa11a5268348760bd7f18974ec73"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.11.0/rvl-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "23917dac34e41966383745bba55194ecff87ae6d9660701618a1b8777fb425ef"
    end
  end

  def install
    bin.install "rvl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rvl --version")
  end
end
