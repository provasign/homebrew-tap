# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.16.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.16.0/prism-v2.16.0-darwin-amd64"
      sha256 "7ef20eca44b5183dda570bfa2169e96377374ef474cca0f111639af0f6c67cc0"

      define_method(:install) do
        bin.install "prism-v2.16.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.16.0/prism-v2.16.0-darwin-arm64"
      sha256 "27ee0b02279a2520c0ca4dce6297150003966b7d26165e57a3953a4453d5b362"

      define_method(:install) do
        bin.install "prism-v2.16.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.16.0/prism-v2.16.0-linux-amd64"
      sha256 "f8bce9acfc705bd9f9122a7a64c62c9636b3330956604ba51a8348d3ac2b46bc"

      define_method(:install) do
        bin.install "prism-v2.16.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.16.0/prism-v2.16.0-linux-arm64"
      sha256 "dff84a4a1c5c7f17c8a0ab4e37891b33a92400f22325ed33e32f0d3bce7fb0ac"

      define_method(:install) do
        bin.install "prism-v2.16.0-linux-arm64" => "prism"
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
