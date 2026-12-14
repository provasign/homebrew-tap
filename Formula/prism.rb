# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.8.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.8.0/prism-v2.8.0-darwin-amd64"
      sha256 "8a080cab1f9c0e7908aca2b8f1ff3543fa270ceb95cb78746f909a1cd242f343"

      define_method(:install) do
        bin.install "prism-v2.8.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.8.0/prism-v2.8.0-darwin-arm64"
      sha256 "3d5542fe880c034b421cfd038ecb8456ee06d0e097a563fd1646f16d763a6753"

      define_method(:install) do
        bin.install "prism-v2.8.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.8.0/prism-v2.8.0-linux-amd64"
      sha256 "2bd915360ec0f2648c2ee2b1b59cc078c591c8fa6181623b4dde92fef0537667"

      define_method(:install) do
        bin.install "prism-v2.8.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.8.0/prism-v2.8.0-linux-arm64"
      sha256 "01b63afba473eb35fc9b0421534e1c81643880e55109b6de6c4275a6d0f30731"

      define_method(:install) do
        bin.install "prism-v2.8.0-linux-arm64" => "prism"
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
