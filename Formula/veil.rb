class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.4.4/veil-v0.4.4-darwin-arm64.tar.gz"
      sha256 "2292577896bff5708cce95e0034a854ebcc013e20154f7d14aa3d108d830cda3"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.4.4/veil-v0.4.4-darwin-x86_64.tar.gz"
      sha256 "b2b2890c3d5d6defe7c22a0d74fc6ecffc2e5fe75d40ba1af3e30f5c852082d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.4.4/veil-v0.4.4-linux-arm64.tar.gz"
      sha256 "086557ffc50e24e8bf369400a4903cd180e50311ec714534d01dd228d64acd4a"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.4.4/veil-v0.4.4-linux-x86_64.tar.gz"
      sha256 "03f929c8265a337ae1dafbf96b50803e07fba742f5cf650027596aef351e8d25"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
