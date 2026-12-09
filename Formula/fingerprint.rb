class Fingerprint < Formula
  desc "Determine whether an artifact matches a known template"
  homepage "https://github.com/cmdrvl/fingerprint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.15.0/fingerprint-v0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "e5b19a7817cb9cce51a8cbe834159b8dc18d0570c1b3dc59a60ee401a2deab3c"
    end
    on_intel do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.15.0/fingerprint-v0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "f86b8e760a8e66ac0fdf48127671b53b950ef9d16c06aa639c14624053f88675"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.15.0/fingerprint-v0.15.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "96e6e5361b9959d742fffb1adf6dd7f9c02df99064a7138cc374ed477ec4af43"
    end
    on_intel do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.15.0/fingerprint-v0.15.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1f268d242359d897d008ecd81765ff35572d79da9d6aec858f9dfb317d2ccdfd"
    end
  end

  def install
    bin.install "fingerprint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fingerprint --version")
  end
end
