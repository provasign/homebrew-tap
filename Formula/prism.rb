# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.10.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.10.0/prism-v2.10.0-darwin-amd64"
      sha256 "a14fe40c68462d54761d4f54756b3349980ce468d1a150f70fd418304b8143d6"

      define_method(:install) do
        bin.install "prism-v2.10.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.10.0/prism-v2.10.0-darwin-arm64"
      sha256 "6438708aa959d670f33abc4252f402eb0ec43b2d17db2c342aa1b425335ca72f"

      define_method(:install) do
        bin.install "prism-v2.10.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.10.0/prism-v2.10.0-linux-amd64"
      sha256 "30efc1d836ef82db9c267c6cb16e592037b489d11af5e9a9cd7ee1e902389f13"

      define_method(:install) do
        bin.install "prism-v2.10.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.10.0/prism-v2.10.0-linux-arm64"
      sha256 "54485dfff254223379ecedad93593c0c554e0622f12ef7c26d6f68ae2dbb29ac"

      define_method(:install) do
        bin.install "prism-v2.10.0-linux-arm64" => "prism"
      end
    end
  end

  def caveats
    <<~EOS
      Prism: context before the edit. It gives your coding agent every caller,
      implementation and test a change affects, resolved by the compiler, not grep.

      Next steps:
        1. cd your-repo
        2. prism init       choose your coding agents and how they reach Prism (MCP or CLI)
        3. prism index      build the code graph
        4. Restart or reload your coding agent; in Claude Code, approve the
           .mcp.json servers if asked, then check: claude mcp list
        5. Commit what init writes

      Run `prism init` again in each project after upgrading.
    EOS
  end

  test do
    assert_match "prism", shell_output("#{bin}/prism version")
  end
end
