# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.4.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.4.1/prism-v2.4.1-darwin-amd64"
      sha256 "e2888901df42e49fb00c863eb451e958906b1307f5fdbb099d398df62eee4133"

      define_method(:install) do
        bin.install "prism-v2.4.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.4.1/prism-v2.4.1-darwin-arm64"
      sha256 "5b40d6dc2c440f9b16026a43991920afc6bae6557da3b4b35ddd694449900abc"

      define_method(:install) do
        bin.install "prism-v2.4.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.4.1/prism-v2.4.1-linux-amd64"
      sha256 "4494d63cb6d7c6e7a6e90fca9d8ba40e86030b8077dfef4f41e3545e61c5a280"

      define_method(:install) do
        bin.install "prism-v2.4.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.4.1/prism-v2.4.1-linux-arm64"
      sha256 "03fddd42a55c219dae70ee96ca27d4be11d95e5f426d27f219d5aa964cbf32e5"

      define_method(:install) do
        bin.install "prism-v2.4.1-linux-arm64" => "prism"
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
