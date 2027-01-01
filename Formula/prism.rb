# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.30.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.30.2/prism-v2.30.2-darwin-amd64"
      sha256 "bd94f07ad5b96110cb8a75bb3b012cdadea074803ed0d3d119d469d79b94809c"

      define_method(:install) do
        bin.install "prism-v2.30.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.30.2/prism-v2.30.2-darwin-arm64"
      sha256 "d7361a50b2240fd7e227c4c511f899eccde439dfa04767318105d33df32e1adc"

      define_method(:install) do
        bin.install "prism-v2.30.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.2/prism-v2.30.2-linux-amd64"
      sha256 "69c82b6d488146a6c2d727a41cdd110e7b6fe7073feb151b74498dc4d09ecd4e"

      define_method(:install) do
        bin.install "prism-v2.30.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.2/prism-v2.30.2-linux-arm64"
      sha256 "072e43a278ffec2a97115d9cea3b999bd808c0f6f6581f04ebea0a91aeb5b73e"

      define_method(:install) do
        bin.install "prism-v2.30.2-linux-arm64" => "prism"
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
