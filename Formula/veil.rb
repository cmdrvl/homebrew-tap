class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.8.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.3/veil-v0.8.3-darwin-arm64.tar.gz"
      sha256 "ee9a92956921ff73f3fce8457dc6f43b4605ccb7d420c0a550c58ce33facf61c"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.3/veil-v0.8.3-darwin-x86_64.tar.gz"
      sha256 "3806799a5176ee1c455b15baca10a0cd928ef5ba6cf04bfdabebdff7521b629d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.3/veil-v0.8.3-linux-arm64.tar.gz"
      sha256 "cbe27d00f4e1a5218c67d31917879239449116c0057ee7e396d187ae88310345"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.3/veil-v0.8.3-linux-x86_64.tar.gz"
      sha256 "ddd7219ca521fa5ed365a92bebb807f9d6891f38c520b798bf79a0dd977dcfe7"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
