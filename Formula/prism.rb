# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.15.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.15.1/prism-v2.15.1-darwin-amd64"
      sha256 "ed0a86a1c318874fd5ad16549cb3e9076d0d26c794935401ddb5ff253465d42b"

      define_method(:install) do
        bin.install "prism-v2.15.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.15.1/prism-v2.15.1-darwin-arm64"
      sha256 "85ae111668a05967561b3675c72c7863d0d8b809fcdf032c716860723b9920b8"

      define_method(:install) do
        bin.install "prism-v2.15.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.1/prism-v2.15.1-linux-amd64"
      sha256 "edbca16bd1882387b87829f1171c29299fa5f4e7676707c9f609b7df69ffed0c"

      define_method(:install) do
        bin.install "prism-v2.15.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.15.1/prism-v2.15.1-linux-arm64"
      sha256 "da99b290d6843294ee7cc5183f18364dbf038b2d6771b22b1bfba0ae8af6c198"

      define_method(:install) do
        bin.install "prism-v2.15.1-linux-arm64" => "prism"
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
