# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.22.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.22.1/prism-v2.22.1-darwin-amd64"
      sha256 "20a42620c6285404b764e6b5cf5b9d414c2b9ce5fb8968071e02e61a7c500812"

      define_method(:install) do
        bin.install "prism-v2.22.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.22.1/prism-v2.22.1-darwin-arm64"
      sha256 "a337dcaeb433dc31e8514e694cc5ca48672a1ac07d2b1b4de6b8776eafac588b"

      define_method(:install) do
        bin.install "prism-v2.22.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.22.1/prism-v2.22.1-linux-amd64"
      sha256 "3bfa66ab2e29f213cbbc1541d98634ae460701c0f970471e4fd2aeeb74903ede"

      define_method(:install) do
        bin.install "prism-v2.22.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.22.1/prism-v2.22.1-linux-arm64"
      sha256 "6e2c052ded6d1172c21188954ef6fb987b97af8ea9132e27219a079f2e5b44c8"

      define_method(:install) do
        bin.install "prism-v2.22.1-linux-arm64" => "prism"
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
