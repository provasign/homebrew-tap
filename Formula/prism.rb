# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "1.9.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v1.9.1/prism-v1.9.1-darwin-amd64"
      sha256 "4cf1ac76a116f8f99b274f0881c5a741fc5f396cdc4d9152a615f808c3645a18"

      define_method(:install) do
        bin.install "prism-v1.9.1-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v1.9.1/prism-v1.9.1-darwin-arm64"
      sha256 "21c6b4074bc04b4d79a9ed9dcd3551dd5647528dff0b57dba232a516c95091b7"

      define_method(:install) do
        bin.install "prism-v1.9.1-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.9.1/prism-v1.9.1-linux-amd64"
      sha256 "ce2937628f2035cb04a9666670281ef057163bcecaf7730faed4d622c400ecdc"

      define_method(:install) do
        bin.install "prism-v1.9.1-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v1.9.1/prism-v1.9.1-linux-arm64"
      sha256 "b16f591aca129a9e0a29ab6726d825dac6c193fe4919629bc3ed4eeb9623739e"

      define_method(:install) do
        bin.install "prism-v1.9.1-linux-arm64" => "prism"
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
