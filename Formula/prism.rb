# typed: false
# frozen_string_literal: true

class Prism < Formula
  desc "Graph-ranked code context for AI coding agents — Grove engine embedded"
  homepage "https://github.com/provasign/prism"
  version "2.25.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/provasign/prism/releases/download/v2.25.0/prism-v2.25.0-darwin-amd64"
      sha256 "4dc65a04ae30b90adc053cf1467d205ff85be6738a1b1b46177877860ea217dd"

      define_method(:install) do
        bin.install "prism-v2.25.0-darwin-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/provasign/prism/releases/download/v2.25.0/prism-v2.25.0-darwin-arm64"
      sha256 "f0884ac6fbb1641aa2c937c076072868500cddc619803f027481bf8a97f2fabe"

      define_method(:install) do
        bin.install "prism-v2.25.0-darwin-arm64" => "prism"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.0/prism-v2.25.0-linux-amd64"
      sha256 "a61e6337a50cfefe0d7f59d637d9830588b58b42cc48eb60c9f56745466b0019"

      define_method(:install) do
        bin.install "prism-v2.25.0-linux-amd64" => "prism"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/provasign/prism/releases/download/v2.25.0/prism-v2.25.0-linux-arm64"
      sha256 "62d8d5eb65e6de5e7b6d5ae3425ee7095f53de628c5ce26f8c3477735f98bef5"

      define_method(:install) do
        bin.install "prism-v2.25.0-linux-arm64" => "prism"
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
