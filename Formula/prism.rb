# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "1.7.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v1.7.1/prism-v1.7.1-darwin-amd64"
      sha256 "9ae7724be57066c787f2a61c9a3ca83067a1f6294d80f32cf767c133cd134b6c"

      define_method(:install) do
        bin.install "prism-v1.7.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v1.7.1/prism-v1.7.1-darwin-arm64"
      sha256 "b17329c808a068438225fed64b6274f8f506122bd649c82e00ae342deb1dc951"

      define_method(:install) do
        bin.install "prism-v1.7.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.7.1/prism-v1.7.1-linux-amd64"
      sha256 "83715f4e6824609f4cf2f6a6bbe2ece20b8960b262c2ae98a1d720c8b3faee9e"

      define_method(:install) do
        bin.install "prism-v1.7.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.7.1/prism-v1.7.1-linux-arm64"
      sha256 "19a33dd1b89372170428e57a67d284431f204a31ec7d0e13bda181ec84ca03ca"

      define_method(:install) do
        bin.install "prism-v1.7.1-linux-arm64" => "prism"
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
