# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.29.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.29.0/prism-v2.29.0-darwin-amd64"
      sha256 "7eb4f160ff973522775bae47fb626bb74d918bb71159403ac3fde989f28fb4eb"

      define_method(:install) do
        bin.install "prism-v2.29.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.29.0/prism-v2.29.0-darwin-arm64"
      sha256 "2017835c852fd8a474cbda62af84e5084d1419f1ec7250559cffd8629646d89d"

      define_method(:install) do
        bin.install "prism-v2.29.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.0/prism-v2.29.0-linux-amd64"
      sha256 "e5ba3f2ca30982cf270d2a63a5dad7e7eb04fac048d243e7b63488eb4cb891d7"

      define_method(:install) do
        bin.install "prism-v2.29.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.0/prism-v2.29.0-linux-arm64"
      sha256 "81e5041f437d0b7de572154da1b59dc3589d1b23f852d6229efbb3e002c0fa91"

      define_method(:install) do
        bin.install "prism-v2.29.0-linux-arm64" => "prism"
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
