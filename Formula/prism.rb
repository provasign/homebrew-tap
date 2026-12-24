# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.15.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.15.0/prism-v2.15.0-darwin-amd64"
      sha256 "281129889ee35f028e1e1524e293d910fa92b8332b3ae84a50dd7c8544e2e51e"

      define_method(:install) do
        bin.install "prism-v2.15.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.15.0/prism-v2.15.0-darwin-arm64"
      sha256 "91b7bffa8d45a32217ba881feb5dd6a48c4386e13d600fbc902b5068bddd946f"

      define_method(:install) do
        bin.install "prism-v2.15.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.0/prism-v2.15.0-linux-amd64"
      sha256 "e9c011b7ded3f68fde67238af757bce7b0f3f43a4a14f473316967205e08234f"

      define_method(:install) do
        bin.install "prism-v2.15.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.0/prism-v2.15.0-linux-arm64"
      sha256 "b1563ec503c9d52500ef15664af140b997b4d920f811cb36f7d3cc1025a7250f"

      define_method(:install) do
        bin.install "prism-v2.15.0-linux-arm64" => "prism"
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
