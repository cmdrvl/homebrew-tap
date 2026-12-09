# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.11.3"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.3/twinning-v0.11.3-aarch64-apple-darwin.tar.gz"
      sha256 "596ea4ca94c6ac22e86d0d7f842769e181b4cc4ddbdad8dc32c8058dd39e25f6"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.3/twinning-v0.11.3-x86_64-apple-darwin.tar.gz"
      sha256 "9649a7b07b413696c9e666c86e12952b57ce0da11d4b01960f4fae76cec6b24a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.3/twinning-v0.11.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef9e485d642394bbb0c03a1480101505bd0f613724d6ea346e9956926fa500b4"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.3/twinning-v0.11.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d1b307d98e245cc6f89ecc559f75368674a4274d8fddb4e5e35a3779dad703c1"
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
