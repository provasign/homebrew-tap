# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "1.8.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v1.8.1/prism-v1.8.1-darwin-amd64"
      sha256 "63eda75a219b0aaf982d1d06d9a94d551562f50d9d10b45c6958586a7b6d4458"

      define_method(:install) do
        bin.install "prism-v1.8.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v1.8.1/prism-v1.8.1-darwin-arm64"
      sha256 "99f581104e4feae8b00af9061c523349907ae7fdc724cce3651d111d19eea351"

      define_method(:install) do
        bin.install "prism-v1.8.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.8.1/prism-v1.8.1-linux-amd64"
      sha256 "d9d77dfd45330f5fd4f4881e60b06400947695baa70ff087a81a0cf1dac810b2"

      define_method(:install) do
        bin.install "prism-v1.8.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.8.1/prism-v1.8.1-linux-arm64"
      sha256 "92ac34a1753fbb4ede7fdf5b65df5a1693e32e79fa4484e45b8ef42d9e298f0e"

      define_method(:install) do
        bin.install "prism-v1.8.1-linux-arm64" => "prism"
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
