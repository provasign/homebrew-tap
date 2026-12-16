# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.9.0/prism-v2.9.0-darwin-amd64"
      sha256 "0487322700b35d2fe3c5f13ce3c5846ea8c9237153909987f906097d08c72e7b"

      define_method(:install) do
        bin.install "prism-v2.9.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.9.0/prism-v2.9.0-darwin-arm64"
      sha256 "f259b498d4db1c1fb35b07c8bbe7874c902f5ca6e0cfb9e8b9a84120c1743514"

      define_method(:install) do
        bin.install "prism-v2.9.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.9.0/prism-v2.9.0-linux-amd64"
      sha256 "913fb6cc73d38431adc4cb2692a8cd96f379d620031e4006d8dfbded56194a18"

      define_method(:install) do
        bin.install "prism-v2.9.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.9.0/prism-v2.9.0-linux-arm64"
      sha256 "89c3ab05f0a5ebbfe0e36d779f86e2429d051717824b0f3e98a3e6fad7b968bd"

      define_method(:install) do
        bin.install "prism-v2.9.0-linux-arm64" => "prism"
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
