class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.1/veil-v0.8.1-darwin-arm64.tar.gz"
      sha256 "e646dafcbfc68117e7f74d0b0c83b4a6e19f3d378b311ded4eabbd53ad3dac50"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.1/veil-v0.8.1-darwin-x86_64.tar.gz"
      sha256 "b4aeabbc0b80fd66de5f49833c95b8ab4ad0d3879b9c84a8886d52678951e30b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.1/veil-v0.8.1-linux-arm64.tar.gz"
      sha256 "b352a26dd5c48b92c9b6db909f9b9d533c01183edff41269a3103eec3bb4a163"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.1/veil-v0.8.1-linux-x86_64.tar.gz"
      sha256 "984900ef9d189c83cfb4241c47752eae5dba865f71159de086c24611b5227162"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
