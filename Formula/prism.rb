# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.30.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.30.1/prism-v2.30.1-darwin-amd64"
      sha256 "dfc9297ff575ba4d9244a267f277526cfbd65a75f11085a29abbdbb8985953fa"

      define_method(:install) do
        bin.install "prism-v2.30.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.30.1/prism-v2.30.1-darwin-arm64"
      sha256 "1b612b624ea3a8d67fed4fcaf8c66aeb55990f2474ffedad3b783eef16370773"

      define_method(:install) do
        bin.install "prism-v2.30.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.1/prism-v2.30.1-linux-amd64"
      sha256 "d955364fe9a06a21c8115cdc916235f8b38e6b735ac5f28a2a3308ad708419d6"

      define_method(:install) do
        bin.install "prism-v2.30.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.1/prism-v2.30.1-linux-arm64"
      sha256 "f50401737a88678f1de404c4b688d0563b4e21f6a5241add1e88c0278680498b"

      define_method(:install) do
        bin.install "prism-v2.30.1-linux-arm64" => "prism"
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
