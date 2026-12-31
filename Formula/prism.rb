# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.30.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.30.0/prism-v2.30.0-darwin-amd64"
      sha256 "5aaa5c6e4e49c77f735cb090bb34bd6e72143363fd829c5062b695bf6fae0ca3"

      define_method(:install) do
        bin.install "prism-v2.30.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.30.0/prism-v2.30.0-darwin-arm64"
      sha256 "e1673c7400aca572f5f581b7641e09c08b94e3400c74ed40e12f5a1e0e7ef7da"

      define_method(:install) do
        bin.install "prism-v2.30.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.0/prism-v2.30.0-linux-amd64"
      sha256 "6652b0148510a0525222d02bfcf65a5b53f171124ee55f3c438e74fcacd352fb"

      define_method(:install) do
        bin.install "prism-v2.30.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.30.0/prism-v2.30.0-linux-arm64"
      sha256 "af20876ea3f6d6faffe626f52aef57e4c09a4d5a67c16aff43b175039480ce54"

      define_method(:install) do
        bin.install "prism-v2.30.0-linux-arm64" => "prism"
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
