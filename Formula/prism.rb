# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.5.0/prism-v2.5.0-darwin-amd64"
      sha256 "2f890e6d64ba1f37a9bd23ca2dbaa22741191cadbeac1693d01de5d1c7f8526d"

      define_method(:install) do
        bin.install "prism-v2.5.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.5.0/prism-v2.5.0-darwin-arm64"
      sha256 "ef550472ed506ffa49c83ae3ea1d09483ca18acd941b1a5965048dcc6653be39"

      define_method(:install) do
        bin.install "prism-v2.5.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.5.0/prism-v2.5.0-linux-amd64"
      sha256 "631bffa08b796217adcef1dc7555b841d539e5b31a862b73381cb23db7e2f231"

      define_method(:install) do
        bin.install "prism-v2.5.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.5.0/prism-v2.5.0-linux-arm64"
      sha256 "da578c4b35016ebf5871fcb56a1daa182f733cc995d2a3b4659310463c5ac602"

      define_method(:install) do
        bin.install "prism-v2.5.0-linux-arm64" => "prism"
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
