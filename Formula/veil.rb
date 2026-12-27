class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.2/veil-v0.8.2-darwin-arm64.tar.gz"
      sha256 "ae1edfc8ba0962f1f1db0030ec528724ce54ea42c0634ace1b1fd80f8debfc2b"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.2/veil-v0.8.2-darwin-x86_64.tar.gz"
      sha256 "30553ba74a8ba6881931f28a2d1d67fb0fe8028ba29cbba969f5b94fc890d344"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.2/veil-v0.8.2-linux-arm64.tar.gz"
      sha256 "33d1fd58c7aff29e163b413565e0641140701030ed9bdab57ae8f70a97c7b9bd"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.8.2/veil-v0.8.2-linux-x86_64.tar.gz"
      sha256 "f24f82b91c2e763793deaaf2b99c855dd02e77f2a7032e70941f3a194df87551"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
