# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.17.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.17.0/prism-v2.17.0-darwin-amd64"
      sha256 "2980df4fdd1998b59bc74fbb7b59df05c6a7bfe7f9bf1889b124f5594fa06fc5"

      define_method(:install) do
        bin.install "prism-v2.17.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.17.0/prism-v2.17.0-darwin-arm64"
      sha256 "d9e93e4d5de0db5b973afaa4e81d0e5878c0ade1623232aef2f5be40b219ab75"

      define_method(:install) do
        bin.install "prism-v2.17.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.17.0/prism-v2.17.0-linux-amd64"
      sha256 "d60e464355b5a879a01c8db6e6b50ebcccc535e42a4b89df685db392686894ba"

      define_method(:install) do
        bin.install "prism-v2.17.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.17.0/prism-v2.17.0-linux-arm64"
      sha256 "ab28afc235bd5558977be3752f3ab5df328a2ce9c65446c4dbe7fe336fac3a32"

      define_method(:install) do
        bin.install "prism-v2.17.0-linux-arm64" => "prism"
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
