# typed: false
# frozen_string_literal: true

class Assess < Formula
  desc "Deterministic decision classification over a spine evidence bundle"
  homepage "https://github.com/cmdrvl/assess"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.5.0/assess-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "4645451b3ce5d068768895592595cff8a1af72b7f2354742bcfcf4fa10fd515c"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.5.0/assess-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d31e47bc63f5e226cd01c5b77c1b7eadcf76fcba6674f65c3621b340d7f3b73"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/assess/releases/download/v0.5.0/assess-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64539f755d14583571fcc85bf7881ee5ae8e3e38ccde20aa32eb613dfbfa3a65"
    end
    on_intel do
      url "https://github.com/cmdrvl/assess/releases/download/v0.5.0/assess-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "12fc99f7e737ba123c212f1a2f3d5d490350d42d0eefc2a3e17c53041ee6667e"
    end
  end

  def install
    bin.install "assess"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/assess --version")
  end
end
