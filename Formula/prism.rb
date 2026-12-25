# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.19.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.19.0/prism-v2.19.0-darwin-amd64"
      sha256 "fc34d250d5ebf636751706aac4204ad4cee011b766f18c313418d22f00798444"

      define_method(:install) do
        bin.install "prism-v2.19.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.19.0/prism-v2.19.0-darwin-arm64"
      sha256 "5c4b3cf753c0a35351412f3391162495d09e6b9d4c368483a9576b833f558117"

      define_method(:install) do
        bin.install "prism-v2.19.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.19.0/prism-v2.19.0-linux-amd64"
      sha256 "d5c7d53f11b6fa5bac4a023844518d5854422e8e279a131015dea140696d7454"

      define_method(:install) do
        bin.install "prism-v2.19.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.19.0/prism-v2.19.0-linux-arm64"
      sha256 "022fde160994b1c1a593e278d195cb58a0f8ad2b1c859b788b87b884c8a5bb1a"

      define_method(:install) do
        bin.install "prism-v2.19.0-linux-arm64" => "prism"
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
