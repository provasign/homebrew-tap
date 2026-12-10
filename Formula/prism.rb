# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.2.0/prism-v2.2.0-darwin-amd64"
      sha256 "cca8d84f7d7c3cb7eada1ae2dfc4e7ebc941052465b450ae88d335b3fa3cd453"

      define_method(:install) do
        bin.install "prism-v2.2.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.2.0/prism-v2.2.0-darwin-arm64"
      sha256 "d1c8f52d17d82c0e62f5c610cc87f8b7a44299c6f497ac4dfd6041a67c6756c4"

      define_method(:install) do
        bin.install "prism-v2.2.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.2.0/prism-v2.2.0-linux-amd64"
      sha256 "fb7af3b596f49359900929284d4964fa54fce8e2686f50beaacf8b64dc50ba8c"

      define_method(:install) do
        bin.install "prism-v2.2.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.2.0/prism-v2.2.0-linux-arm64"
      sha256 "b2dcb843053f2ad71f5d1a4872dbc3ad35768a83e8fa8cbd5735b7babf393e20"

      define_method(:install) do
        bin.install "prism-v2.2.0-linux-arm64" => "prism"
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
