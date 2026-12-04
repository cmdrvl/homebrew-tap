# typed: false
# frozen_string_literal: true

class Pack < Formula
  desc "Seal artifacts into immutable, self-verifiable evidence packs"
  homepage "https://github.com/cmdrvl/pack"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/pack/releases/download/v0.9.0/pack-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "f93816d4e2f0d92db1e02322b8ab5d91078bbc3691fadc35e1a2d60c3c020c2b"
    end
    on_intel do
      url "https://github.com/cmdrvl/pack/releases/download/v0.9.0/pack-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "23c6b0ad9f9be350152c77612de7a5d1419bdfca3f4312a787099380f028bf79"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/pack/releases/download/v0.9.0/pack-0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a060c3172a946d4fa1109a6b70dbfc40d949ea0fe58cc010d046cea8a178d82e"
    end
    on_intel do
      url "https://github.com/cmdrvl/pack/releases/download/v0.9.0/pack-0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ff9bc93d47cf7d9d3b8e9dd493e0265eadad0edb731752e37e559b7e1b32147"
    end
  end

  def install
    bin.install "pack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pack --version")
  end
end
