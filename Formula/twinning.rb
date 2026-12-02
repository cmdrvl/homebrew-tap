# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.9.1"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.1/twinning-v0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "6bd5261e229958bc3ce759d5192d7a884a8342913f6ba409c385feabe04dbb17"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.1/twinning-v0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "b168e3d5dc3e95b90e3608fb97e38cd1f15973a777610478f4623b7784331814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.1/twinning-v0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1dd6a68e395daca4fb3dc170f3eae35d464b6132b1ca246558fee977103ad3f"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.1/twinning-v0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "14e6504ccfef58505beced11ae779aa575eed8a5018ba6716460a87014a69dfd"
    end
  end

  def install
    bin.install "twinning"
    bin.install "twinning-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twinning --version")
  end
end
