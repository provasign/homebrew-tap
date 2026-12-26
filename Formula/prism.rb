# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.21.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.21.0/prism-v2.21.0-darwin-amd64"
      sha256 "7d281b51b5056d09fb4d5087e864fd8f290dbc246d17516c4a3714a437683e59"

      define_method(:install) do
        bin.install "prism-v2.21.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.21.0/prism-v2.21.0-darwin-arm64"
      sha256 "905119c33299bf8ecdce6631ad989b780aeae52b78659a7dfd81d6d19d93e857"

      define_method(:install) do
        bin.install "prism-v2.21.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.21.0/prism-v2.21.0-linux-amd64"
      sha256 "c55df9d7ea4b1001633103ce340a23889eaa020ae1c2071519bf2d55810fafaa"

      define_method(:install) do
        bin.install "prism-v2.21.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.21.0/prism-v2.21.0-linux-arm64"
      sha256 "206cc1f01d4cfd248a7a8bb21f797a508401c8ca91f2bf43d0c3138d1f5aae2c"

      define_method(:install) do
        bin.install "prism-v2.21.0-linux-arm64" => "prism"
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
