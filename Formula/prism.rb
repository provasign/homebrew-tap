# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.0.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.0.2/prism-v2.0.2-darwin-amd64"
      sha256 "d7af1e0582c227048bb1f0e44fa41935507b8d6a2f2e84f60456ad40a481ed8a"

      define_method(:install) do
        bin.install "prism-v2.0.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.0.2/prism-v2.0.2-darwin-arm64"
      sha256 "98f2b32ed059387685de26736020c46647e004f11f281710335898cef05e58a7"

      define_method(:install) do
        bin.install "prism-v2.0.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.2/prism-v2.0.2-linux-amd64"
      sha256 "98a25096146ff223647785c2d378f015c636403eb84882dd965c140d63f5ffa7"

      define_method(:install) do
        bin.install "prism-v2.0.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.2/prism-v2.0.2-linux-arm64"
      sha256 "a3b27912989f1ac2121b40910042043ce8839cd3f4644f0df212bd90880dd8fa"

      define_method(:install) do
        bin.install "prism-v2.0.2-linux-arm64" => "prism"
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
