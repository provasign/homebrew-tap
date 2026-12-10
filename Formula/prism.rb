# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.3.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.3.1/prism-v2.3.1-darwin-amd64"
      sha256 "47be1de0d0fbaabd0e4cf2120f7dd0c61a031ec96cab39193945d1575be97b0e"

      define_method(:install) do
        bin.install "prism-v2.3.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.3.1/prism-v2.3.1-darwin-arm64"
      sha256 "038c6f7df23e3c2514cd020f2ed259b0f6434121dca86cc895053957605c1299"

      define_method(:install) do
        bin.install "prism-v2.3.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.3.1/prism-v2.3.1-linux-amd64"
      sha256 "ef84f69c2ee1add17bb31c054ae0f22e8c68f6c8435c75dffec949c61c6bd2ca"

      define_method(:install) do
        bin.install "prism-v2.3.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.3.1/prism-v2.3.1-linux-arm64"
      sha256 "dba24d44430a1c29ece18d3a43e5e92613abc89e6bf472417440444f94085bf2"

      define_method(:install) do
        bin.install "prism-v2.3.1-linux-arm64" => "prism"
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
