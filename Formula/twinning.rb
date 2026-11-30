# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.8.0"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.8.0/twinning-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "ffc824ec57493e5c5673a7d8336224e59a666deab9a416b1f970941e49b5de99"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.8.0/twinning-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "43063ea9492e7f9819fb597f73cfc5662b85ab1e7e8c605c2163cf597c8b0a85"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.8.0/twinning-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb7d3d38c50b7ae55bcb7a49023e7caadb422abc42377434478f95c7ad2558e6"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.8.0/twinning-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f12d6b9ab40ac93d89dcc11fce54d380e4965b2032516aec0ac642a26fa4f6c0"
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
