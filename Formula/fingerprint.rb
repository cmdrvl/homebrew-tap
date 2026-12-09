class Fingerprint < Formula
  desc "Determine whether an artifact matches a known template"
  homepage "https://github.com/cmdrvl/fingerprint"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.14.1/fingerprint-v0.14.1-aarch64-apple-darwin.tar.gz"
      sha256 "ed852f5d95c8cd4d0237811040d9357f0fbf7d28eb096c49fbfa9b85bf9c1c73"
    end
    on_intel do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.14.1/fingerprint-v0.14.1-x86_64-apple-darwin.tar.gz"
      sha256 "35d19cafaee94a41c1e3ede56b5106418717bd3ded2d2e4c12c627c98b97bcd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.14.1/fingerprint-v0.14.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85e4a4ae74199227045695fc5c8f4ed20a25d405f8dbd697936860c4f6f12535"
    end
    on_intel do
      url "https://github.com/cmdrvl/fingerprint/releases/download/v0.14.1/fingerprint-v0.14.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "390063fd9ddd0f3ccdf455be05737bb86c19e274aa286eecc5631aa762bead94"
    end
  end

  def install
    bin.install "fingerprint"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fingerprint --version")
  end
end
