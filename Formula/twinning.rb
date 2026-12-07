# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.10.0"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.10.0/twinning-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "12d5df68f1381fca15607d013928f55aae264fdc552af1c58ed6e7a3310a4fac"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.10.0/twinning-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "5cafdd879115cf89c1070f72e8117915783123fc9dd6d0505c9033efd7427888"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.10.0/twinning-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11cc32570448630ead8f57b551855315ffb3343f88e1a6589f19474af6f21742"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.10.0/twinning-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "845596a7145a324da85a285ca0f5a7795410b3f074d4d040e16f66c9814a75b0"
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
