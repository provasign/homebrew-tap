# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.23.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.23.1/prism-v2.23.1-darwin-amd64"
      sha256 "d0d33d0169f93abdbef020d1e32aa861d4f7ae3120b557eb24dc8957d44a2846"

      define_method(:install) do
        bin.install "prism-v2.23.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.23.1/prism-v2.23.1-darwin-arm64"
      sha256 "f0f71a0a7f82980c8e86768ccd76fdeacd69b6d1c187e2f87ad808761714d1e1"

      define_method(:install) do
        bin.install "prism-v2.23.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.1/prism-v2.23.1-linux-amd64"
      sha256 "e5526979acb62c1bf81810da441cb032d1db1502a2e75aa2ecdf7ba46c6ccbe9"

      define_method(:install) do
        bin.install "prism-v2.23.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.23.1/prism-v2.23.1-linux-arm64"
      sha256 "d3ea62c2a3f07ed34f7df308fc65561b5c61920655b618b94732d1ea99873bda"

      define_method(:install) do
        bin.install "prism-v2.23.1-linux-arm64" => "prism"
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
