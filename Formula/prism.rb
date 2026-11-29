# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "1.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v1.9.0/prism-v1.9.0-darwin-amd64"
      sha256 "bd0bf06c3525b73be25427b15ce270db7f37272007e45904f8696d7ca92bcf2c"

      define_method(:install) do
        bin.install "prism-v1.9.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v1.9.0/prism-v1.9.0-darwin-arm64"
      sha256 "e3788dca7825fbb96bea3be27c8564180251fd096cc4c62422d7e1b29f6931be"

      define_method(:install) do
        bin.install "prism-v1.9.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.9.0/prism-v1.9.0-linux-amd64"
      sha256 "b40ade1d3bf9deed283760db6a34a859c70021c43765c49899f9c8961012519d"

      define_method(:install) do
        bin.install "prism-v1.9.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.9.0/prism-v1.9.0-linux-arm64"
      sha256 "209c121b02c3be20dc4366bc3137224df4d477474b4533e0bc0b776b856113fe"

      define_method(:install) do
        bin.install "prism-v1.9.0-linux-arm64" => "prism"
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
