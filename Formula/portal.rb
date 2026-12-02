class Portal < Formula
  desc "Compile boundary policies and replay decisions offline"
  homepage "https://github.com/cmdrvl/portal"
  version "0.1.0"
  license "MIT"
  depends_on "gmp"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/portal/releases/download/v0.1.0/portal-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "4c4cd292d07f79e0735c5b6c3cbba8864cc8d9204ec58a4f0f975ac9f2f25b5e"
    else
      url "https://github.com/cmdrvl/portal/releases/download/v0.1.0/portal-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d87ebcf43f2f8ffb52339a9e45cdf8b932c7e0257a00c6c25a8c25406ec19634"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/cmdrvl/portal/releases/download/v0.1.0/portal-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "096c8942ae5c38a5b6385ef581bd4d4c062c15f98de8c4e02c109bc0ad49178f"
    else
      url "https://github.com/cmdrvl/portal/releases/download/v0.1.0/portal-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "560b87abbb02ad39712e34500af1dc89c2ba3c808b34c1090444850b72e3f3da"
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
