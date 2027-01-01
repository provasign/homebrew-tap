# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.30.4"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.30.4/prism-v2.30.4-darwin-amd64"
      sha256 "cb92007b1b2d6462d84cbae3d7362910325014f87e23bd7e85757b095205f85d"

      define_method(:install) do
        bin.install "prism-v2.30.4-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.30.4/prism-v2.30.4-darwin-arm64"
      sha256 "1201183ef19fe71b026b08ef5ea66c5b71ab6f7c13081af672f2d3eb800463c7"

      define_method(:install) do
        bin.install "prism-v2.30.4-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.4/prism-v2.30.4-linux-amd64"
      sha256 "0e91a644104223a6800f09bf9c4445aa3a3687f5a3749189f39467c850e24705"

      define_method(:install) do
        bin.install "prism-v2.30.4-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.4/prism-v2.30.4-linux-arm64"
      sha256 "3879e9a97f816203cff14501db2ffe20a8587161e5f82b6b34936bea984db229"

      define_method(:install) do
        bin.install "prism-v2.30.4-linux-arm64" => "prism"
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
