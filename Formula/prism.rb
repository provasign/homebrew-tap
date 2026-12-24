# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.15.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.15.2/prism-v2.15.2-darwin-amd64"
      sha256 "10dbcdc61e59cbf535a2a04a58a657ee49456dc2ed944142b7f606e1bd633ba9"

      define_method(:install) do
        bin.install "prism-v2.15.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.15.2/prism-v2.15.2-darwin-arm64"
      sha256 "27b92c5886dde571e1a343d018e216e7021a6f69491310f3ac9dd950195b4b0c"

      define_method(:install) do
        bin.install "prism-v2.15.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.2/prism-v2.15.2-linux-amd64"
      sha256 "d422f4524d9018f22ea31d2d051f8248e70da8e061201b5223f61cfbc80ae633"

      define_method(:install) do
        bin.install "prism-v2.15.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.2/prism-v2.15.2-linux-arm64"
      sha256 "d3e8f182ae4919714b40a03e331a14ae986f31a97613cb1fad24ed8d5c19f98d"

      define_method(:install) do
        bin.install "prism-v2.15.2-linux-arm64" => "prism"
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
