class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.6.0/veil-v0.6.0-darwin-arm64.tar.gz"
      sha256 "409644279fb773cda6d9c4eea1cb232c39972e16e20e95ce3df486b4cdd754b8"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.6.0/veil-v0.6.0-darwin-x86_64.tar.gz"
      sha256 "fec69f26265b7da26f97e17cdf2fa2816e1cfab3968f710373182a5106317f94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.6.0/veil-v0.6.0-linux-arm64.tar.gz"
      sha256 "e84569b592b57070434f979418e7c2f1ddc7d09df5adbf03c398d860ca8ea8c9"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.6.0/veil-v0.6.0-linux-x86_64.tar.gz"
      sha256 "64b09bf028c5eca1e40b6271ce0a2dd58a86a6b21a70f8a1441743bba7d2b164"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
