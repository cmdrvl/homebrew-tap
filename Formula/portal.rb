class Portal < Formula
  desc "Compile boundary policies and replay decisions offline"
  homepage "https://github.com/cmdrvl/portal"
  version "0.2.0"
  license "MIT"
  depends_on "gmp"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/portal/releases/download/v0.2.0/portal-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab9729905287300dd5b87c363e8fe1a08b1b3a0309f1ad04b98cc918ed1da111"
    else
      url "https://github.com/cmdrvl/portal/releases/download/v0.2.0/portal-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "8b76abe37b118c4c6c62a33b7af02198543083aa9bd1e888dac0a41d4ceecb8e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/portal/releases/download/v0.2.0/portal-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4eeca63f08f5d5087433b5003397920d452eef63994f37108baaf2c005deea7d"
    else
      url "https://github.com/cmdrvl/portal/releases/download/v0.2.0/portal-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ae150ae17e8547a00376347d28fc2ecfcf87f2a2d74e95978585755aa049b85"
    end
  end

  def install
    bin.install "portal"
    bin.install "portal-compiler"
    bin.install "portal-gate"
    bin.install "covenant"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/portal --version")
  end
end
