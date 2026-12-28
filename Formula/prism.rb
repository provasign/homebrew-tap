# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.25.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.25.2/prism-v2.25.2-darwin-amd64"
      sha256 "8a3f2070b9d3513054d5347421e123ece8e32d531e3737690b0f3969a28692c3"

      define_method(:install) do
        bin.install "prism-v2.25.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.25.2/prism-v2.25.2-darwin-arm64"
      sha256 "3a173b5365df7632359cb6f26e852212f6b17d7f056d438068479969867ff484"

      define_method(:install) do
        bin.install "prism-v2.25.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.2/prism-v2.25.2-linux-amd64"
      sha256 "63c06a8fd46e9a11e36470d2baa2cad421b1a2bd9eb4426a0a8819931729efb8"

      define_method(:install) do
        bin.install "prism-v2.25.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.2/prism-v2.25.2-linux-arm64"
      sha256 "786cb1b16afba69ee7b4e5106dd1296f0a191f3685b53751f0b1187d13e6ea4e"

      define_method(:install) do
        bin.install "prism-v2.25.2-linux-arm64" => "prism"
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
