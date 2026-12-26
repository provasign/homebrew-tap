# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.23.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.23.0/prism-v2.23.0-darwin-amd64"
      sha256 "28c6af51a4d86dd82a9478842d98072912e253c8a84fccfdcec1d69d0957987c"

      define_method(:install) do
        bin.install "prism-v2.23.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.23.0/prism-v2.23.0-darwin-arm64"
      sha256 "82d6b5fa7193504a1e6699ef7b42a82e1d33feaec4ee00456533f8c1bf1074b0"

      define_method(:install) do
        bin.install "prism-v2.23.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.0/prism-v2.23.0-linux-amd64"
      sha256 "6c6f42b56d15b617bcafb1f02d5cf986861322a2340b1937e445a65d6430ff90"

      define_method(:install) do
        bin.install "prism-v2.23.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.0/prism-v2.23.0-linux-arm64"
      sha256 "7f2307bbf4c2da56fedd4a19aefdc7a3b21e0e55fa5d5da9b2862cbbaa81f653"

      define_method(:install) do
        bin.install "prism-v2.23.0-linux-arm64" => "prism"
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
