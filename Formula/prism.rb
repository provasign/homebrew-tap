# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.7.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.7.1/prism-v2.7.1-darwin-amd64"
      sha256 "73630cd4c1bca343a2694986383a9e1fb87b792753001ae433ec038e875d3803"

      define_method(:install) do
        bin.install "prism-v2.7.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.7.1/prism-v2.7.1-darwin-arm64"
      sha256 "3335f2fc5addedba236942513dab8885616d0197ab4ccacc836bb617e3196937"

      define_method(:install) do
        bin.install "prism-v2.7.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.7.1/prism-v2.7.1-linux-amd64"
      sha256 "860bbe1f4b69084ef8209b169bfc1b5b9c9ae53f27ec6ce648551acd0159e1c3"

      define_method(:install) do
        bin.install "prism-v2.7.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.7.1/prism-v2.7.1-linux-arm64"
      sha256 "a296b8a8daac940d610fc883a567b442399fc1aab1861bf029c676878d3da9ba"

      define_method(:install) do
        bin.install "prism-v2.7.1-linux-arm64" => "prism"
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
