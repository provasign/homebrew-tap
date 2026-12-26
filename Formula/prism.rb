# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.22.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.22.0/prism-v2.22.0-darwin-amd64"
      sha256 "1de0fb01877f16674dcc5a784c7c5f32d368a5f2752f231ed4922d687bcfa16e"

      define_method(:install) do
        bin.install "prism-v2.22.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.22.0/prism-v2.22.0-darwin-arm64"
      sha256 "70d21978508988337a91b500e3277c9c3265cda7ab33f222dcdc530c5f8ed77d"

      define_method(:install) do
        bin.install "prism-v2.22.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.22.0/prism-v2.22.0-linux-amd64"
      sha256 "b09dcc64f083a904b1b8a53996544f7af62568b2e01d8be9aeb833cdb8efce26"

      define_method(:install) do
        bin.install "prism-v2.22.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.22.0/prism-v2.22.0-linux-arm64"
      sha256 "ffd51816c878549eb3949e4cff3170fc1b3eec24064419063f93b9c3708f028b"

      define_method(:install) do
        bin.install "prism-v2.22.0-linux-arm64" => "prism"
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
