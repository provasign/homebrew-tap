# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "1.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v1.7.0/prism-v1.7.0-darwin-amd64"
      sha256 "bc7436b06352b62683851723d79135a0210fdd7c013250c7f4e2218cbfd17d2c"

      define_method(:install) do
        bin.install "prism-v1.7.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v1.7.0/prism-v1.7.0-darwin-arm64"
      sha256 "2cb820a7caa9437c8d432777bc20527ad84a2af8ae29afef7856e670857a6bed"

      define_method(:install) do
        bin.install "prism-v1.7.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.7.0/prism-v1.7.0-linux-amd64"
      sha256 "a66b2abae2da431aadb2223ac2cc2d92aee8128acef42d2d0b6766e8c622d6d5"

      define_method(:install) do
        bin.install "prism-v1.7.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.7.0/prism-v1.7.0-linux-arm64"
      sha256 "4ac0dd63cc8cf89633e27290096a03f88e9cbf53477e320a10120a58957aee77"

      define_method(:install) do
        bin.install "prism-v1.7.0-linux-arm64" => "prism"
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
