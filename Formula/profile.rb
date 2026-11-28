# typed: false
# frozen_string_literal: true

class Profile < Formula
  desc "Create, validate, and freeze column-scoping profiles"
  homepage "https://github.com/cmdrvl/profile"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/profile/releases/download/v0.14.0/profile-v0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "532c86f2d381140518d5fe6407a29735894bc9d4f0e3dd1054e04a624317fd15"
    end
    on_intel do
      url "https://github.com/cmdrvl/profile/releases/download/v0.14.0/profile-v0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "12ca54ffbb2748506c0a621f8fe703b516026b18b7a9bbabce18e6c0db7b89cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/profile/releases/download/v0.14.0/profile-v0.14.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4acda0f05152a35cc17f7b5bb672b7123e2df4c0bfab524ad488fc094fb7315"
    end
    on_intel do
      url "https://github.com/cmdrvl/profile/releases/download/v0.14.0/profile-v0.14.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98ff96b9f8dcd478c261c3eb43370b5a4281eb79e7bb98dcca552de09f258542"
    end
  end

  def install
    bin.install "profile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/profile --version")
  end
end
