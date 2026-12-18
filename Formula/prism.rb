# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.14.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.14.0/prism-v2.14.0-darwin-amd64"
      sha256 "f6cdff2476328505cf4391b4fd99f6d90797ae7ddcadf09f879f24c9ac78bb91"

      define_method(:install) do
        bin.install "prism-v2.14.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.14.0/prism-v2.14.0-darwin-arm64"
      sha256 "2b07d60b053b7af52b51501a4cdb224c417d84734c98ac70a4355a1c26b82b1c"

      define_method(:install) do
        bin.install "prism-v2.14.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.14.0/prism-v2.14.0-linux-amd64"
      sha256 "cf1d380812d927dbf6fc7a4b3337e89570dac94aa4ff2772f5bd5e56159edaf5"

      define_method(:install) do
        bin.install "prism-v2.14.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.14.0/prism-v2.14.0-linux-arm64"
      sha256 "cce1f0ca3368fd9cc1dcd36472da0dcb6443a24ecfb9795416feb1f71a7a76e2"

      define_method(:install) do
        bin.install "prism-v2.14.0-linux-arm64" => "prism"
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
