class Veil < Formula
  desc "Data exfiltration guard for AI coding agents"
  homepage "https://github.com/cmdrvl/veil"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.5.0/veil-v0.5.0-darwin-arm64.tar.gz"
      sha256 "6c103d111d6a2cd18dba2f141e420fbcd9b03c56b2c18a6baefe17e9e5e97cce"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.5.0/veil-v0.5.0-darwin-x86_64.tar.gz"
      sha256 "9cf4b85bb9c94da33e05fda9fb367d71f863a445ed35aebecee8ac50dc8cdc8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/veil/releases/download/v0.5.0/veil-v0.5.0-linux-arm64.tar.gz"
      sha256 "3e24daa8950b85498494fc3b29a8a510c9a8212834359000fb484b5d50b2ab1e"
    end

    on_intel do
      url "https://github.com/cmdrvl/veil/releases/download/v0.5.0/veil-v0.5.0-linux-x86_64.tar.gz"
      sha256 "1a54e6da1150935b64a590b739295ac3a149b9eaf8601b81ed20fa47f2b3cfe0"
    end
  end

  def install
    bin.install "veil"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/veil --version")
  end
end
