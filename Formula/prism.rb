# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.28.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.28.1/prism-v2.28.1-darwin-amd64"
      sha256 "0f33725f5346202137a4edbe9fe8afed0cabf5e9668e529e8ef992d1b8e279f4"

      define_method(:install) do
        bin.install "prism-v2.28.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.28.1/prism-v2.28.1-darwin-arm64"
      sha256 "c229a90271844a9b6d8e16247c87668681b97dc0d3613daf475eed1d019ca3ac"

      define_method(:install) do
        bin.install "prism-v2.28.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.28.1/prism-v2.28.1-linux-amd64"
      sha256 "a51a0c330f75acd24cb3392d7b70220a553a6045b7b5c873d03591797a09a6f3"

      define_method(:install) do
        bin.install "prism-v2.28.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.28.1/prism-v2.28.1-linux-arm64"
      sha256 "b88eba5816244d643f67f0b14c7b06ea4fe2d51856babe0221181d96f1769646"

      define_method(:install) do
        bin.install "prism-v2.28.1-linux-arm64" => "prism"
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
