# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.27.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.27.0/prism-v2.27.0-darwin-amd64"
      sha256 "e5ad7fb64a9e4cf0e0519dddc3dc419e77e5cd52c8dde66f15e5e05d313cc05e"

      define_method(:install) do
        bin.install "prism-v2.27.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.27.0/prism-v2.27.0-darwin-arm64"
      sha256 "bc6879f5e71ec602ed767db25d9c958a52e09d4750c58a474c522a6a470028c1"

      define_method(:install) do
        bin.install "prism-v2.27.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.27.0/prism-v2.27.0-linux-amd64"
      sha256 "2d28775fc91f0a3352f776b8844c0003c6611ef8bdc3917a79c179338ba24cc6"

      define_method(:install) do
        bin.install "prism-v2.27.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.27.0/prism-v2.27.0-linux-arm64"
      sha256 "3fe74b1b4c8fec18ef0e52335f41733d8c2e35254171cebd859b635c16553ef0"

      define_method(:install) do
        bin.install "prism-v2.27.0-linux-arm64" => "prism"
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
