# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.3.0/prism-v2.3.0-darwin-amd64"
      sha256 "4353e827634b2c5d40dc13a4ddeae4845beec62c772c7d4829db54a736938e6b"

      define_method(:install) do
        bin.install "prism-v2.2.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.3.0/prism-v2.3.0-darwin-arm64"
      sha256 "13b592d2754802811ba7d9ab973de2f31ea19e133d073ff5c7ca67c32d2d9908"

      define_method(:install) do
        bin.install "prism-v2.2.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.3.0/prism-v2.3.0-linux-amd64"
      sha256 "b865ff10b37eefc874d2cafb94f20b982e41f3a8fcc0be35c0f550bd46ae7f97"

      define_method(:install) do
        bin.install "prism-v2.2.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.3.0/prism-v2.3.0-linux-arm64"
      sha256 "e38e4ad009963edfa84294b5732645a025fddd7a98e31c5d9e7f61f6d28bcf1e"

      define_method(:install) do
        bin.install "prism-v2.2.0-linux-arm64" => "prism"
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
