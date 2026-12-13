# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.7.0/prism-v2.7.0-darwin-amd64"
      sha256 "2713b07a880c2c3c800ee72248cfccef2fe7b8e9bf0175ce42f44786c0d5fe05"

      define_method(:install) do
        bin.install "prism-v2.7.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.7.0/prism-v2.7.0-darwin-arm64"
      sha256 "37e6009f98ea49829b4358ff3c07577efd465c94af1fcb64d75ad35da4a68152"

      define_method(:install) do
        bin.install "prism-v2.7.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.7.0/prism-v2.7.0-linux-amd64"
      sha256 "2a83709f0751b9ab5236e237c57c39debd74da72bd4c65256c6a83cd38dd2b1d"

      define_method(:install) do
        bin.install "prism-v2.7.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.7.0/prism-v2.7.0-linux-arm64"
      sha256 "822428d6d771c791267816710d6b3ddd248c6ff826965e5766ec26b5aebf099a"

      define_method(:install) do
        bin.install "prism-v2.7.0-linux-arm64" => "prism"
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
