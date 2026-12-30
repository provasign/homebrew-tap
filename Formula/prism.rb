# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.29.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.29.1/prism-v2.29.1-darwin-amd64"
      sha256 "daadb2ef66603a21c61a6cefa8b104f47d6753f3e1824ebccb97f64d1ff9f620"

      define_method(:install) do
        bin.install "prism-v2.29.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.29.1/prism-v2.29.1-darwin-arm64"
      sha256 "995672c02fb6398993506882015badc92c405db9e433893bc934a617e9e72ab9"

      define_method(:install) do
        bin.install "prism-v2.29.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.1/prism-v2.29.1-linux-amd64"
      sha256 "a201d384786c58d8554d315457b486a7637a65a1a284c265936a6974a7e4f631"

      define_method(:install) do
        bin.install "prism-v2.29.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.29.1/prism-v2.29.1-linux-arm64"
      sha256 "e8e8423e98544463307fe338e3da8beaf0e73699bc2055741939d7cbfd828402"

      define_method(:install) do
        bin.install "prism-v2.29.1-linux-arm64" => "prism"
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
