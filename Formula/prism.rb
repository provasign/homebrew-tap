# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.15.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.15.3/prism-v2.15.3-darwin-amd64"
      sha256 "a3e7f3324756c134752cd7668da6640558c0ab7057c45b3b038aefda5cc84c17"

      define_method(:install) do
        bin.install "prism-v2.15.3-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.15.3/prism-v2.15.3-darwin-arm64"
      sha256 "4829d8dcaf480dd4560c708baa5892e44f2458d8de1fb63db8b7e1fd93572033"

      define_method(:install) do
        bin.install "prism-v2.15.3-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.3/prism-v2.15.3-linux-amd64"
      sha256 "84499f7818d8dfaec7d0d6baf8dd0d192b5f12311419ff29b50a4f0ed7224af9"

      define_method(:install) do
        bin.install "prism-v2.15.3-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.3/prism-v2.15.3-linux-arm64"
      sha256 "745776a0642774c39ccb5911f70c69f85991c88a551be137ee8f2028c792b7b4"

      define_method(:install) do
        bin.install "prism-v2.15.3-linux-arm64" => "prism"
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
