# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.23.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.23.2/prism-v2.23.2-darwin-amd64"
      sha256 "5088d1583e5cfe87a074e1f2508aa2016169297de2ce04ddb0fd368039398c12"

      define_method(:install) do
        bin.install "prism-v2.23.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.23.2/prism-v2.23.2-darwin-arm64"
      sha256 "f99dda701f663d05e516f930ca205c9f4a0ba87304513e9a228c72048e99d5a5"

      define_method(:install) do
        bin.install "prism-v2.23.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.2/prism-v2.23.2-linux-amd64"
      sha256 "9f9661993068a8f5ad055422b7f47372fd496e3089f45b80a39d7eb1f780ee04"

      define_method(:install) do
        bin.install "prism-v2.23.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.2/prism-v2.23.2-linux-arm64"
      sha256 "a980653306282436fc61193c440dee7ecff6d9f6997d7b477bc395bd9fc72847"

      define_method(:install) do
        bin.install "prism-v2.23.2-linux-arm64" => "prism"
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
