# typed: false
# frozen_string_literal: true

class Verify < Formula
  desc "Deterministic constraint evaluation for the epistemic spine"
  homepage "https://github.com/cmdrvl/verify"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.2/verify-v0.10.2-aarch64-apple-darwin.tar.gz"
      sha256 "d0ba5573cb9c85802296a9ca889105c93f81e0177774435a381f332e6f43589f"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.2/verify-v0.10.2-x86_64-apple-darwin.tar.gz"
      sha256 "ae4ac4bd34e192b749ed8dda73e706484c8c9cb0f108622775190f214763cbab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.2/verify-v0.10.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "242cf8424967bcdcb5a62a4fc9d07437ac674b7b67186a662a07767e913b588c"
    end
    on_intel do
      url "https://github.com/cmdrvl/verify/releases/download/v0.10.2/verify-v0.10.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6bb6110bb1cf83b898f007ec19a4efbcc780799303169ed481fc41e8a62092b"
    end
  end

  def install
    bin.install "verify"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/verify --version")
    assert_match "verify doctor health: healthy", shell_output("#{bin}/verify doctor health")
  end
end
