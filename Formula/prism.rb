# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.13.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.13.0/prism-v2.13.0-darwin-amd64"
      sha256 "f2e0fd7e030d5af39e818c9b71bb70f179d95d7ee3dfb7c6eb815478e0706e70"

      define_method(:install) do
        bin.install "prism-v2.13.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.13.0/prism-v2.13.0-darwin-arm64"
      sha256 "ef3d83f70cf598f5711cd830334364e91152277c8a2be63e310a50a32232fe72"

      define_method(:install) do
        bin.install "prism-v2.13.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.13.0/prism-v2.13.0-linux-amd64"
      sha256 "799628c8742f6831ff9ba97c9cef800a84839a1b2cd339cadccc4b350fa82f2c"

      define_method(:install) do
        bin.install "prism-v2.13.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.13.0/prism-v2.13.0-linux-arm64"
      sha256 "7dfb6b88ece857ffd6e5d12f72dfec5d426f71bc829b74d0809a277d692d9878"

      define_method(:install) do
        bin.install "prism-v2.13.0-linux-arm64" => "prism"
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
