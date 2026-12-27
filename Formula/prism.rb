# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.24.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.24.0/prism-v2.24.0-darwin-amd64"
      sha256 "e7ec724e36d32b0d65660141a626398152ab889b2e22fc45ba60f7dfcbc7dce5"

      define_method(:install) do
        bin.install "prism-v2.24.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.24.0/prism-v2.24.0-darwin-arm64"
      sha256 "53ba31de3abfd0b2c0e0c121e17c287cb94e40b102cf5eeb3f611c933ff99f63"

      define_method(:install) do
        bin.install "prism-v2.24.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.24.0/prism-v2.24.0-linux-amd64"
      sha256 "55185baa2c85b3ec02eac7871c08139100cda20f83d57bb896273301365f6154"

      define_method(:install) do
        bin.install "prism-v2.24.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.24.0/prism-v2.24.0-linux-arm64"
      sha256 "324ff7f3cf0ee51999ee4abafa3aeee7988c452076081bfd1093ebb34ecd140b"

      define_method(:install) do
        bin.install "prism-v2.24.0-linux-arm64" => "prism"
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
