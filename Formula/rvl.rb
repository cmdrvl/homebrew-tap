# typed: false
# frozen_string_literal: true

class Rvl < Formula
  desc "Reveal the smallest set of numeric changes that explain what actually changed"
  homepage "https://github.com/cmdrvl/rvl"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.12.0/rvl-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "20bc466f7d51303eadf133e496bbedf8ab172cdc5d8492a73428891626ad6017"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.12.0/rvl-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "1a97e11f33543312c1cc5b19b9794bbe9a5de73230cf9addc08c5df06062e285"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.12.0/rvl-v0.12.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a676dea848f8f7b9d1f2e4350e3d08162ce855478009743acfd5465362ec9e22"
    end
    on_intel do
      url "https://github.com/cmdrvl/rvl/releases/download/v0.12.0/rvl-v0.12.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fcc64afa39c50058fef70cfdf6af0d8755e26f01402cab5198e3cb217fe4706"
    end
  end

  def install
    bin.install "rvl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rvl --version")
  end
end
