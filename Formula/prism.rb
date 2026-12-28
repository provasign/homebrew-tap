# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.26.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.26.0/prism-v2.26.0-darwin-amd64"
      sha256 "b3d6d3c24e59ae4557632e39ffc9d404a6c1f535b6d4409836b1f3ff869e839e"

      define_method(:install) do
        bin.install "prism-v2.26.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.26.0/prism-v2.26.0-darwin-arm64"
      sha256 "33ab324e0f13f71524eb23a5906caab615fa3726c0c3439e66c8d0076bc8cde3"

      define_method(:install) do
        bin.install "prism-v2.26.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.26.0/prism-v2.26.0-linux-amd64"
      sha256 "0d5a842ff88004c79e540158c0be8bc15e12ac4ad2d395207a00acea1d8fb4b3"

      define_method(:install) do
        bin.install "prism-v2.26.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.26.0/prism-v2.26.0-linux-arm64"
      sha256 "3afbd97fd3b22c56302f42268ce953428e8837519a300e4b52e3c5abbb9d0a7f"

      define_method(:install) do
        bin.install "prism-v2.26.0-linux-arm64" => "prism"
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
