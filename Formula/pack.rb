# typed: false
# frozen_string_literal: true

class Pack < Formula
  desc "Seal artifacts into immutable, self-verifiable evidence packs"
  homepage "https://github.com/cmdrvl/pack"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/pack/releases/download/v0.10.0/pack-0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "473012bbac321284a5e05e5e64956bbc77945e66d7a4af18c6467a3f7b5bf463"
    end
    on_intel do
      url "https://github.com/cmdrvl/pack/releases/download/v0.10.0/pack-0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "b23dad347a2cd6ba2646805521b244a936aa8064c246adef63f3ccdc55646ef3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/pack/releases/download/v0.10.0/pack-0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "68cbe158fa15d0d3a559cc48193c11f6e2497569d59e4cc8ce50366e312e40cd"
    end
    on_intel do
      url "https://github.com/cmdrvl/pack/releases/download/v0.10.0/pack-0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e7c194236e8144ed7292dac0469a6be453d8d182c82a552d450fb5b73c9f07d"
    end
  end

  def install
    bin.install "pack"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pack --version")
  end
end
