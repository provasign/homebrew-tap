# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.6.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.6.0/prism-v2.6.0-darwin-amd64"
      sha256 "f601d82205764108d52cfd90ae10c6161453e844e62a5f7b2b30ccb5e99e4f7d"

      define_method(:install) do
        bin.install "prism-v2.6.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.6.0/prism-v2.6.0-darwin-arm64"
      sha256 "8e330a6680452a446c4f8d14d6ffb57ed29e85352fcb7fe558e8afc2ab81a5ad"

      define_method(:install) do
        bin.install "prism-v2.6.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.6.0/prism-v2.6.0-linux-amd64"
      sha256 "77bf72d2ddea20141917fb594fabe245204341b99b075afe8d0ca18dc4bfc480"

      define_method(:install) do
        bin.install "prism-v2.6.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.6.0/prism-v2.6.0-linux-arm64"
      sha256 "30322581a77bcea21839721ed5c0c1a23bdd8d6ff91ce716f4443fa15d45e80d"

      define_method(:install) do
        bin.install "prism-v2.6.0-linux-arm64" => "prism"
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
