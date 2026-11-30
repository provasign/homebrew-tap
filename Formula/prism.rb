# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.0.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.0.1/prism-v2.0.1-darwin-amd64"
      sha256 "becb9b8f85bd98693e648b068b0379123cd440e17e6f0400fa051ff85b0d192b"

      define_method(:install) do
        bin.install "prism-v2.0.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.0.1/prism-v2.0.1-darwin-arm64"
      sha256 "5ab3ee69205d673cd438465482fe8e1af93afe1d8609b424e900751080397cb3"

      define_method(:install) do
        bin.install "prism-v2.0.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.1/prism-v2.0.1-linux-amd64"
      sha256 "f39c3b642f65b74c45028b71f8a2217c05a48c9315e3d6bf0729ab2d2348f5f2"

      define_method(:install) do
        bin.install "prism-v2.0.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.1/prism-v2.0.1-linux-arm64"
      sha256 "59b53f9d76bff084843e021ebfc94a49b844c138aec45052b3927c1b54fdd38f"

      define_method(:install) do
        bin.install "prism-v2.0.1-linux-arm64" => "prism"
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
