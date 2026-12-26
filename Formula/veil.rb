class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.7.0/veil-v0.7.0-darwin-arm64.tar.gz"
      sha256 "da415ea46a1ff6cf87bf3907215b416dcce1be381ed42afa13e00c63386bb92b"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.7.0/veil-v0.7.0-darwin-x86_64.tar.gz"
      sha256 "e0fbb410413109db95c6cd206637a1853a34f90b01aeafb67dd596a54e89acff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.7.0/veil-v0.7.0-linux-arm64.tar.gz"
      sha256 "9d95899b972d0f4fbcaf2cd8f240faa8dc14a5bc09b50eb3a52c50cf6447c5c8"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.7.0/veil-v0.7.0-linux-x86_64.tar.gz"
      sha256 "9c42c1a5ae78a35a3e15c465f527c56739bcab53e29e1e15e7d7e79a75b8902f"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
