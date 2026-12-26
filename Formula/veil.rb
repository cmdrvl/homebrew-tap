class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.0/veil-v0.8.0-darwin-arm64.tar.gz"
      sha256 "3b36d62d6ccde9f3518014fa39b7c1392208aac3e27c2f5117f9f2a15c9fc2b0"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.0/veil-v0.8.0-darwin-x86_64.tar.gz"
      sha256 "a2580873289846c3df49e0595faed7221e873aaaa84693627381b02bd3019e4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.0/veil-v0.8.0-linux-arm64.tar.gz"
      sha256 "bccc1aed2df593c1217e34fb068a093505ad04246e39fec1c5922c1c2df7e61e"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.0/veil-v0.8.0-linux-x86_64.tar.gz"
      sha256 "599e7dab69b1192a2ec4d745b8f5bc72da6d689fb9fd664518b4a58dfb8e0e05"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
