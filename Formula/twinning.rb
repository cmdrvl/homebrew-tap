# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.11.2"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.2/twinning-v0.11.2-aarch64-apple-darwin.tar.gz"
      sha256 "af947b6836ffecc8950be66bfa8d127a1484f2525301909e0a014694be154280"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.2/twinning-v0.11.2-x86_64-apple-darwin.tar.gz"
      sha256 "0165d67b7f6a37f8a105a0ca766c988042d98567b9a97a960fb4883fb74e8d4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.2/twinning-v0.11.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f840fca99ba78b5c4ee5657ad6b77a064294d74e36c17e5715cce9d81b020d0"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.2/twinning-v0.11.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0d950d4f1324c790a37bc27181300070ab0e820531b73b8317f3c5b2a6e86dd"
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
