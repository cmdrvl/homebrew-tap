# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.11.0"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.0/twinning-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "e71d828204f8827cddf5f8d4f5bc3f93477eb392755a0286c3d0973fee5f0b28"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.0/twinning-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "e457656b1b976f5da899e0b21ff686f621118b13f6768dabee759027bf0076fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.0/twinning-v0.11.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a93acbb1537d756d5dc4096a022534ac155a884691dd1ff54697fe931f3cca28"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.0/twinning-v0.11.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba01b99895e241b6fd7122165dfc4bd6a3f70b02b78b939ef59267f6f6cc1c34"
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
