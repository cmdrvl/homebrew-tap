# typed: false
# frozen_string_literal: true

class Twinning < Formula
  desc "Runnable twins of Postgres, REST, and Snowflake contracts, with an MCP server"
  homepage "https://cmdrvl.com/twinning/"
  version "0.11.1"
  license "MIT"


  on_macos do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.1/twinning-v0.11.1-aarch64-apple-darwin.tar.gz"
      sha256 "379e32407892ddc8662eae8bb7e09dbda3cf2d9071fdf5d797a7c34ebf974bb5"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.1/twinning-v0.11.1-x86_64-apple-darwin.tar.gz"
      sha256 "6b17d750c868fd9f2854fd86238d39e969728f08dcd8450b796d984ddab658fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.1/twinning-v0.11.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b24e00cacec78a0747f3ee83361964bd32e6e0a71db8e0f8bbcfe6a8a336701d"
    end
    on_intel do
      url "https://github.com/cmdrvl/twinning/releases/download/v0.11.1/twinning-v0.11.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6851a92835d85aadd5661c251e7542172471f419a80bd0be191b544861a6db8"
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
