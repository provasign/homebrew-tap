# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.11.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.11.0/prism-v2.11.0-darwin-amd64"
      sha256 "340c0792a761a636feb35d90674cd74340c8c2969090897beb16afcc00e02257"

      define_method(:install) do
        bin.install "prism-v2.11.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.11.0/prism-v2.11.0-darwin-arm64"
      sha256 "98eab33665c049ddd4cba2aed9bd864540980e83195ddecfd459d8f8b10fd8d6"

      define_method(:install) do
        bin.install "prism-v2.11.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.11.0/prism-v2.11.0-linux-amd64"
      sha256 "6ac4c77a021bd9591d473f3ed1a9a336494e8cdea58a70cb6202756c6123b339"

      define_method(:install) do
        bin.install "prism-v2.11.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.11.0/prism-v2.11.0-linux-arm64"
      sha256 "843694f7c889f863098412824e8da76ebac0bac1b3c1129b4e1d28f9d82e8af0"

      define_method(:install) do
        bin.install "prism-v2.11.0-linux-arm64" => "prism"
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
