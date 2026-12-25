# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.18.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.18.0/prism-v2.18.0-darwin-amd64"
      sha256 "4e09ac6b4f1e948a2a9eae3f7247f81bf7ea8d29561f9e1fb41920712c6f2168"

      define_method(:install) do
        bin.install "prism-v2.18.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.18.0/prism-v2.18.0-darwin-arm64"
      sha256 "b71004bca19da46bf86fa873cb23813d70e56abe88a5c669dea6309bce4a6fe6"

      define_method(:install) do
        bin.install "prism-v2.18.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.18.0/prism-v2.18.0-linux-amd64"
      sha256 "f7936d1ac4e8b999b7d3a85ce1c53f7836d8191fcd56cc590c1fa08a749b0d9c"

      define_method(:install) do
        bin.install "prism-v2.18.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.18.0/prism-v2.18.0-linux-arm64"
      sha256 "a12c180a2620e7fe7cf84fa52eca4a8c8f4c5b3e93b55e0dc114f7ae93e7a3f5"

      define_method(:install) do
        bin.install "prism-v2.18.0-linux-arm64" => "prism"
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
