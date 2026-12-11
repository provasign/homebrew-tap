# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.4.0/prism-v2.4.0-darwin-amd64"
      sha256 "1be28e1388f3d7e2876202a0003ff1c74340b5dae733e46d0968e85de3c9d5b4"

      define_method(:install) do
        bin.install "prism-v2.4.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.4.0/prism-v2.4.0-darwin-arm64"
      sha256 "b6e413431aa2b9683ac1499ea8ae8a02eade31df88ef4e03813a4d1c29032acb"

      define_method(:install) do
        bin.install "prism-v2.4.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.4.0/prism-v2.4.0-linux-amd64"
      sha256 "291ecc2656e758ba0d09be1ed07a8f1be031ff8d830c130e61e1308be9425baf"

      define_method(:install) do
        bin.install "prism-v2.4.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.4.0/prism-v2.4.0-linux-arm64"
      sha256 "78e6b94861edc45dcc15b1dbf755fc18bc186b80932464a94e85f7131dd09a9d"

      define_method(:install) do
        bin.install "prism-v2.4.0-linux-arm64" => "prism"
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
