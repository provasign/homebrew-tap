# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.24.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.24.2/prism-v2.24.2-darwin-amd64"
      sha256 "c89b5e2b25d4f6c22d0558027aec27c09530d3f2a844b34a481e367726895a3c"

      define_method(:install) do
        bin.install "prism-v2.24.2-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.24.2/prism-v2.24.2-darwin-arm64"
      sha256 "08743388f64b831b152ed78ec59638c070e3e1ca169fa6256999bcb0017c3bff"

      define_method(:install) do
        bin.install "prism-v2.24.2-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.24.2/prism-v2.24.2-linux-amd64"
      sha256 "cd0eb2fcd452a48a1dc5498833a7ed0cf244c0be6cd3009f06b83d2da4dc1b35"

      define_method(:install) do
        bin.install "prism-v2.24.2-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.24.2/prism-v2.24.2-linux-arm64"
      sha256 "0fdcb6edf81c4e4aecbdc5f2a800f681358a7bbf932b50a2c0d6831e39a5f634"

      define_method(:install) do
        bin.install "prism-v2.24.2-linux-arm64" => "prism"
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
