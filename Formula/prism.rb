# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.0.0/prism-v2.0.0-darwin-amd64"
      sha256 "82b87d6b55a2bee524da43f60dfb969bf0ec163b1f43bf89d81c1674dd50053d"

      define_method(:install) do
        bin.install "prism-v2.0.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.0.0/prism-v2.0.0-darwin-arm64"
      sha256 "f1d1ffb29272b4490755af82c7eabc6e625d436de6518b20bf1f0ac9086b41f5"

      define_method(:install) do
        bin.install "prism-v2.0.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.0/prism-v2.0.0-linux-amd64"
      sha256 "9c83b2da6a2fe7bceaa4d84c18f85970f6e8b3e097bb8876cfa1fd62fd4c55db"

      define_method(:install) do
        bin.install "prism-v2.0.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.0.0/prism-v2.0.0-linux-arm64"
      sha256 "a6848b0f1188e1f03604dca68fe0818af3f34253831e7758e3d253ef8e4f1ff1"

      define_method(:install) do
        bin.install "prism-v2.0.0-linux-arm64" => "prism"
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
