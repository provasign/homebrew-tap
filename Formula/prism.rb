# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.20.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.20.0/prism-v2.20.0-darwin-amd64"
      sha256 "2e83d9803b94bfa4067ef9345b12e6e801398eaa8e93b055206eaed7fbaed3ac"

      define_method(:install) do
        bin.install "prism-v2.20.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.20.0/prism-v2.20.0-darwin-arm64"
      sha256 "4f1a5a9b923bfc5ba0fc03df2da4f8e52b5489424caa9c42af9b8e7246991a57"

      define_method(:install) do
        bin.install "prism-v2.20.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.20.0/prism-v2.20.0-linux-amd64"
      sha256 "26da7794244b2dcf23404404b02814a2d1a684fd1664922c36b1b618ee1f668c"

      define_method(:install) do
        bin.install "prism-v2.20.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.20.0/prism-v2.20.0-linux-arm64"
      sha256 "49f010773097924d9db314f5250e7fd89b7658d9073df26a37a6cf7ecb448a3e"

      define_method(:install) do
        bin.install "prism-v2.20.0-linux-arm64" => "prism"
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
