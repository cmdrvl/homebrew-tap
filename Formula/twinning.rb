# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.9.2"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.2/twinning-v0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "04a6645559ca449bdc27ff6010fa161d0eb153ce66e99ac7a975af444b28d902"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.2/twinning-v0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "bd85ab8879b93b99ece39692a41eacc5e9bb21127b71a7e2512721066386efb8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.2/twinning-v0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9cf702c33df570ab168b2502b9b6dc15842f18b0018ab8e3d439bede4e2be01a"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.9.2/twinning-v0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9ea0022b7d0d92ac490609b7121ef422f4779abff4a9f89b22919d7640b620b"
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
